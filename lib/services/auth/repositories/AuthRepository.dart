import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<AppUser?> getCurrentUser(String userId) async {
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
      return getCurrentUser(userCredential.user!.uid);
    } on FirebaseAuthException catch (e) {
      throw Exception('Email atau Password Salah: ${e.message}');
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
          level: 0,
          activeListings: 0,
          rating: 0.0,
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

  Future<void> logout() async {
    await _auth.signOut();
  }
}
