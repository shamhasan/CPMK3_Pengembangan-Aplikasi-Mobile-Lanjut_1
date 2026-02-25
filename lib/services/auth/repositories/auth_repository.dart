import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/services/auth/datasources/auth_data_source.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';

class AuthRepository {
  final AuthDataSource source;

  AuthRepository(this.source);

  User? get currentUser => source.currentUser;

  Future<Either<FirebaseException, void>> login(
    String email,
    String password,
  ) async {
    return await source.login(email, password);
  }

  Future<Either<FirebaseException, AppUser?>> register(
    String email,
    String password,
    String name,
    String role,
  ) async {
    return await source.register(email, password, name, role);
  }

  Future<Either<FirebaseException, AppUser?>> getUser(String uid) async {
    return await source.getUser(uid);
  }

  Future<Either<FirebaseException, AppUser>> updateUser(
    AppUser updatedUser,
  ) async {
    return await source.updateUser(updatedUser);
  }

  Future<Either<FirebaseException, void>> sendEmailVerification() async {
    return await source.sendEmailVerification();
  }

  Future<Either<FirebaseException, bool>> checkEmailVerified() async {
    return await source.checkEmailVerified();
  }

  Future<Either<String, String>> phoneVerify(
    AppUser user,
    String phoneNumber,
  ) async {
    return await source.phoneVerify(user, phoneNumber);
  }

  Future<Either<String, String>> phoneAndAddressVerify(
    AppUser user,
    String phoneNumber,
    String address,
  ) async {
    return await source.phoneAndAddressVerify(user, phoneNumber, address);
  }

  Future<Either<FirebaseException, void>> updateSellerLevel(String uid) async {
    return await source.updateSellerLevel(uid);
  }

  Future<Either<FirebaseException, void>> logout() async {
    return await source.logout();
  }
}
