import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? get currentUser => _auth.currentUser;

  Future<AppUser?> getUser(String userId) async {
    try {
      DocumentSnapshot doc = await _firestore
          .collection('users')
          .doc(userId)
          .get();
      if (doc.exists) {
        return AppUser.fromJson(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      throw Exception('Gagal Mengambil User: $e');
    }
  }

  Future<AppUser?> login(String email, String password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return getUser(userCredential.user!.uid);
    } catch (e) {
      throw Exception('Gagal Login: $e');
    }
  }

  Future<AppUser?> register(
    String email,
    String password,
    String name,
    String role,
  ) async {
    try {
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      String uid = credential.user!.uid;

      AppUser? newUser;
      if (role == "seller") {
        newUser = Seller(
          id: uid,
          email: email,
          name: name,
          phoneNumber: '',
          address: 'Indonesia',
          level: 0,
          activeListings: 0,
          rating: 0.0,
          isEmailVerified: false,
          isPhoneVerified: false,
          totalSales: 0,
        );
      } else if (role == "buyer") {
        newUser = Buyer(
          id: uid,
          email: email,
          name: name,
          phoneNumber: '',
          address: '',
          totalSales: 0,
        );
      } else {
        newUser = Admin(id: uid, email: email, name: name);
      }

      await _firestore.collection('users').doc(uid).set(newUser.toJson());

      return newUser;
    } catch (e) {
      throw Exception('Gagal Registrasi: $e');
    }
  }

  Future<AppUser> updateUser(AppUser updatedUser) async {
    try {
      await _firestore
          .collection('users')
          .doc(updatedUser.id)
          .update(updatedUser.toJson());
      return updatedUser;
    } catch (e) {
      throw Exception('Gagal Memperbarui User: $e');
    }
  }

  Future<void> sendEmailVerification() async {
    try {
      final user = _auth.currentUser;
      if (user != null && !user.emailVerified) {
        await user.sendEmailVerification();
        Get.snackbar(
          'Verifikasi Email',
          'Email verifikasi telah dikirim. Silakan cek inbox Anda.',
        );
        if (user.phoneNumber != null && user.emailVerified) {
          await updateSellerLevel(user.uid);
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Gagal mengirim email verifikasi: $e');
    }
  }

  Future<bool> checkEmailVerified() async {
    final user = _auth.currentUser;
    if (user != null) {
      await user.reload();
      if (user.emailVerified) {
        await _firestore.collection('users').doc(user.uid).update({
          'isEmailVerified': true,
        });
        if (user.phoneNumber != null && user.emailVerified) {
          await updateSellerLevel(user.uid);
        }
        return true;
      }
    }
    return false;
  }

  Future<Either<String, String>> phoneVerify(
    AppUser user,
    String phoneNumber,
  ) async {
    try {
      await _firestore.collection('users').doc(user.id).update({
        'phoneNumber': phoneNumber,
        'isPhoneVerified': true,
      });

      return const Right(
        "Nomor HP berhasil disimpan dan diverifikasi otomatis.",
      );
    } catch (e) {
      log("Error verify phone number: $e");
      return const Left(
        "Terjadi kesalahan saat menyimpan nomor. Silakan coba lagi.",
      );
    }
  }

  Future<Either<String, String>> phoneAndAddressVerify(
    AppUser user,
    String phoneNumber,
    String address,
  ) async {
    try {
      await _firestore.collection('users').doc(user.id).update({
        'address': address,
        'phoneNumber': phoneNumber,
        'isPhoneVerified': true,
      });

      return const Right("Your data has been updated successfully.");
    } catch (e) {
      log("Error verify address: $e");
      return const Left(
        "An error occurred while saving your data. Please try again.",
      );
    }
  }

  Future<void> updateSellerLevel(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (!doc.exists) return;

      bool emailVerified = doc['isEmailVerified'] ?? false;
      bool phoneVerified = doc['isPhoneVerified'] ?? false;
      int currentLevel = doc['level'] ?? 0;
      int totalSales = doc['totalSales'] ?? 0;
      double avgRating = doc['rating'] ?? 0.0;

      if (emailVerified && phoneVerified && currentLevel < 1) {
        await _firestore.collection('users').doc(uid).update({'level': 1});
        Get.snackbar(
          "Level Up",
          "Selamat! Akun Anda telah naik ke Level ${currentLevel + 1}.",
        );
      }
      if (totalSales >= 5 && avgRating >= 4.3 && currentLevel < 2) {
        {
          await _firestore.collection('users').doc(uid).update({'level': 2});
          Get.snackbar("Level Up", "Selamat! Akun Anda telah naik ke Level 2.");
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Gagal memperbarui level: $e');
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}
