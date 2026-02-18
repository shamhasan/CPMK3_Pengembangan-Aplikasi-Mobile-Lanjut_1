import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? get currentUser => _auth.currentUser;
  String? _verificationId;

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
          level: 0,
          activeListings: 0,
          rating: 0.0,
          isEmailVerified: false,
          isPhoneVerified: false,
          totalSales: 0,
        );
      } else if (role == "buyer") {
        newUser = Buyer(id: uid, email: email, name: name);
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

  Future<bool> checkPhoneVerified() async {
    final user = _auth.currentUser;
    if (user != null) {
      await user.reload();
      if (user.phoneNumber != null) {
        await _firestore.collection('users').doc(user.uid).update({
          'isPhoneVerified': true,
          'phoneNumber': user.phoneNumber,
        });
        await updateSellerLevel(user.uid);
        return true;
      }
    }
    return false;
  }

  Future<void> sendPhoneVerification(
    String phoneNumber,
    Function onCodeSent,
  ) async {
    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          await _auth.currentUser?.linkWithCredential(credential);
          Get.showSnackbar(
            GetSnackBar(
              title: 'Verifikasi Berhasil',
              message: 'Nomor telepon berhasil diverifikasi.',
              duration: Duration(seconds: 3),
            ),
          );
        },
        verificationFailed: (FirebaseAuthException e) {
          if (e.code == "invalid-phone-number") {
            Get.snackbar('Error', 'Nomor telepon tidak valid');
          } else {
            Get.snackbar(
              'Error',
              'Gagal mengirim kode verifikasi: ${e.message}',
            );
          }
        },
        codeSent: (String verificationId, int? resendToken) {
          _verificationId = verificationId;
          onCodeSent();
          Get.showSnackbar(
            GetSnackBar(
              title: 'Kode Terkirim',
              message: 'Kode verifikasi telah dikirim ke $phoneNumber.',
              duration: Duration(seconds: 3),
            ),
          );
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          _verificationId = verificationId;
        },
      );
    } catch (e) {
      Get.showSnackbar(
        GetSnackBar(
          title: 'Error',
          message: 'Terjadi kegagalan: $e',
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  Future<bool> verifyCode(String smsCode) async {
    try {
      if (_verificationId == null) {
        Get.snackbar(
          'Error',
          'Kode verifikasi tidak ditemukan. Silakan coba lagi.',
        );
        return false;
      }
      final credential = PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: smsCode,
      );

      await _auth.currentUser?.linkWithCredential(credential);
      return true;
    } catch (e) {
      Get.showSnackbar(
        GetSnackBar(
          title: 'Error',
          message:
              'Kode verifikasi salah atau sudah kadaluarsa. Silakan coba lagi.',
          duration: Duration(seconds: 3),
        ),
      );
      return false;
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
