import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:shared_preferences/shared_preferences.dart';

class MessageServices {
  static final _firebaseStorage = FirebaseStorage.instance.ref();
  static final chatRef = FirebaseFirestore.instance.collection("Chats");
  static final messageRef = FirebaseFirestore.instance.collection("messages");

  static Future<void> updateMessage( String chatId, String messageId) async {
    return await  chatRef.doc(chatId).collection('messages').doc(messageId).update({"wasReceived": true});
  }

}
