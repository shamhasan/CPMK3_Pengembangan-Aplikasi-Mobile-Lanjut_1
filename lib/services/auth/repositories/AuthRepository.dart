import 'package:cloud_firestore/cloud_firestore.dart';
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
          level: 0,
          activeListings: 0,
          rating: 0.0,
          isEmailVerified: false,
          isPhoneVerified: false,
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

  Future<void> sendEmailVerification() async {
    try {
      final user = _auth.currentUser;
      if (user != null && !user.emailVerified) {
        await user.sendEmailVerification();
        Get.snackbar(
          'Verifikasi Email',
          'Email verifikasi telah dikirim. Silakan cek inbox Anda.',
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal mengirim email verifikasi: $e',
      );
    }
  }

  Future<bool> checkEmailVerified() async {
    final user = _auth.currentUser;
    if (user != null) {
      await user.reload(); 
      return user.emailVerified;
    }
    return false;
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}
