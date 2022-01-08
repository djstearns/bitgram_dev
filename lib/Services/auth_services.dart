import 'package:bitgram/Models/user_model.dart';
import 'package:bitgram/Utils/helper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AuthServices {
  static final auth = FirebaseAuth.instance;
  static final _firestoreRef = FirebaseFirestore.instance;
  static final userRef = _firestoreRef.collection("users");

  static Future<User> getCurrentUser() async {
    User currentUser;
    currentUser = auth.currentUser;
    print('currentuser:');
    print(currentUser.toString());
    return currentUser;
  }

  static Future<Map<String, dynamic>> getUserDetails(userId) async {
    DocumentSnapshot _userData = await userRef.doc(userId).get();
    var data = _userData.data();
    print('userDetal:');
    print(data.toString());
    return data;
  }

  static Future<String> signIn({String email, String password}) async {
    String result;
    try {
      await auth
          .signInWithEmailAndPassword(email: email, password: password)
          .then((value) async {
        if (value != null) {
          setCurrentUserToMap(value.user.uid);
        } else {
          result = "Something went wrong";
        }
        result = "Success";
      });
    } catch (e) {
      result = e.toString();
    }
    return result;
  }

  static Future<String> signUp(
      {String email, String username, String password}) async {
    String result;
    try {
      await auth
          .createUserWithEmailAndPassword(email: email, password: password)
          .then((value) async {
        if (value != null) {
          await uploadUserDatatoFirestore(
              uid: value.user.uid, email: value.user.email, username: username);

          // We need to check this out user.User.fromJson(await getUserDetails(value.user.uid));
        } else {
          result = "Something went wrong";
        }
        result = "Success";
      });
    } on FirebaseAuthException catch (e) {
      result = e.toString();
    }
    return result;
  }

  static Future<void> uploadUserDatatoFirestore(
      {String uid, String email, String username}) async {
    try {
      UserModel().uid = uid;
      UserModel().email = email;
      UserModel().username = username;
      UserModel().friends = [];
      await userRef.doc(uid).set(UserModel().toJson());
    } catch (e) {
      print(e);
    }
  }

  static Future<String> updateUserDatainFirestore(
      {String uid, String email, String username, List friends}) async {
    String res;
    try {
      UserModel().uid = uid;
      UserModel().email = email;
      UserModel().username = username;
      UserModel().friends = friends;
      await userRef.doc(uid).update(UserModel().toJson());
      res = "Success";
    } catch (e) {
      res = e.toString();
    }
    return res;
  }

  static Future<void> setCurrentUserToMap(userId) async {
    var userMap = await getUserDetails(userId);
    print(userMap['username']);
    UserModel().email = userMap['email'];
    UserModel().username = userMap['username'];
    UserModel().uid = userId;
    UserModel().friends = userMap['friends'];
  }

  static Future<bool> signOut() async {
    var result;
    try {
      await auth.signOut();
      result = true;
    } catch (e) {
      result = false;
    }
    return result;
  }
}
