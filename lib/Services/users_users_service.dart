import 'package:bitgram/Models/user_model.dart';
import 'package:bitgram/Utils/helper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:bitgram/Services/email_services.dart';

import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:fluttertoast/fluttertoast.dart';

class UseruServices {
  static final auth = FirebaseAuth.instance;
  static final _firestoreRef = FirebaseFirestore.instance;
  static final userRef = _firestoreRef.collection("users");
  static final useruRef = _firestoreRef.collection("users_users");
  static final myUid = FirebaseAuth.instance.currentUser.uid;


  static Future<User> getCurrentUser() async {
    User currentUser;
    currentUser = auth.currentUser;

    return currentUser;
  }

  static Future<QuerySnapshot<Map<String, dynamic>>> getFriends(userId) async {
    DocumentSnapshot _userData = await useruRef.doc(userId).get();
    var data = _userData.data();
    log(data);
    return data;
  }

  static Future<String> createFriend(String email) async {
    var body = {
      "user_id" : FirebaseAuth.instance.currentUser.uid,
      "email" : email
    };

    EmailServices.createEmail(email);

    var friend = await useruRef.add(body);
    return friend.id;
    //return null;
    //await useruRef.doc(chatId).collection("messages").add(messageBody);
    //chatRef.doc(chatId).update({"lastMsg": message, "createdAt": createdAt});
    // var _tempUser = await DAL.getUserDetails(recieverId);
    // var ee = jsonEncode(_tempUser);
    // FCMNotification.sendNotification(UserModel.user.fullName, message, _tempUser['token'], "MSG", chatId);
  }

}
