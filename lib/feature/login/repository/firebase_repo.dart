import 'dart:developer';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/feature/login/model/user_model.dart';
import 'package:flutter_application_1/feature/login/repository/image_cloud_service.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseRepo {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<UserCredential?> SignInGoogle() async {
    try {
      await GoogleSignIn.instance.initialize();
      final googleUser = await GoogleSignIn.instance.authenticate();
      final googleAuth = googleUser.authentication;
      final credential = GoogleAuthProvider.credential(idToken: googleAuth.idToken);
      final userCredential = await _auth.signInWithCredential(credential);
      return userCredential;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return null;
      }
      rethrow;
    } catch (e) {
      print('Google Sign-In Error: $e');
      rethrow;
    }
  }

  //   Future<String> saveUserDetails(String name, String phoneNumber, File? profileImage) async {
  //     final userRef = firestore.collection('users').doc();
  //     String? imageUrl;
  //     if (profileImage != null) {
  //       final imageRef = _storage.ref().child('profile_images/${userRef.id}.jpg');
  //       final uploadTask = await imageRef.putFile(profileImage);
  //       imageUrl = await uploadTask.ref.getDownloadURL();
  //       await userRef.set({
  //         'id': userRef.id,
  //         'name': name,
  //         'phoneNumber': phoneNumber,
  //         'profileImage': imageUrl,
  //         'createdAt': FieldValue.serverTimestamp(),
  //       });
  //     }
  //     return userRef.id;
  //   }
  // }

  Future<String> saveUserDetails(String name, String phoneNumber, File? profileImage) async {
    try {
      final userRef = firestore.collection('users').doc();
      String? imageUrl;

      if (profileImage != null) {
        imageUrl = await CloudinaryService().uploadImage(profileImage);
      }

      await userRef.set({
        'id': userRef.id,
        'name': name,
        'phoneNumber': phoneNumber,
        'profileImage': imageUrl,
        'createdAt': FieldValue.serverTimestamp(),
      });

      return userRef.id;
    } on FirebaseException catch (e) {
      log('Firebase error code: ${e.code}');
      log('Firebase error message: ${e.message}');
      rethrow;
    } catch (e) {
      log('Error saving user: $e');
      rethrow;
    }
  }

  // Future<List<UserModel>> GetUserDetails() async {
  //   try {
  //     final product = await firestore.collection("users").get();
  //     log("total docs: ${product.docs.length}");
  //     for (var doc in product.docs) {
  //       log("doc data: ${doc.data()}");
  //     }
  //     return product.docs
  //         .map((doc) => UserModel.fromMap(doc.data()))
  //         .toList();
  //   } catch (e) {
  //     throw Exception("Failed to load products from firebase");
  //   }
}
