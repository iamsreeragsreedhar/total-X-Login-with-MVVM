import 'dart:developer';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseRepo {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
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

  Future<String> saveUserDetails(String name, String phoneNumber, File? profileImage) async {
    final userRef = _firestore.collection('users').doc();
    String? imageUrl;
    if (profileImage != null) {
      final imageRef = _storage.ref().child('profile_images/${userRef.id}.jpg');
      final uploadTask = await imageRef.putFile(profileImage);
      imageUrl = await uploadTask.ref.getDownloadURL();
      await userRef.set({
        'id': userRef.id,
        'name': name,
        'phoneNumber': phoneNumber,
        'profileImage': imageUrl,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
    return userRef.id;
  }
}

Future<void> GetUserDetails() async {
  
}
