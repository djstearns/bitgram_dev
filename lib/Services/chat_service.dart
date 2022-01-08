import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:shared_preferences/shared_preferences.dart';

class ChatServices {
  static final _firebaseStorage = FirebaseStorage.instance.ref();
  static final chatRef = FirebaseFirestore.instance.collection("Chats");
  static final userRef = FirebaseFirestore.instance.collection("users");
  static final myUid = FirebaseAuth.instance.currentUser.uid;

  static Future<String> initChat(recieverId, [String lastMsg]) async {
    DocumentSnapshot _userData = await userRef.doc(myUid).get();
    Map myData = _userData.data();
    final userName = myData['username'];

    DocumentSnapshot _recieverData = await userRef.doc(recieverId).get();
    Map recieverData = _recieverData.data();
    final recieverName = recieverData['username'];

    var body = {
      "createdAt": FieldValue.serverTimestamp(),
      "lastMsg": lastMsg,
      "users": [FirebaseAuth.instance.currentUser.uid, recieverId],
      "isBlocked": false,
      "isBlockedBy": "",
      "userNames": {myUid: userName, recieverId: recieverName}
    };
    var chat = await chatRef.add(body);
    return chat.id;
  }

  static Future<DocumentSnapshot<Map<String, dynamic>>> getChat(recieverId) async {
    var _temp = await chatRef.where("users", arrayContainsAny: [recieverId]).get();
    DocumentSnapshot _data;
    for (var chat in _temp.docs) {
      if (chat.data()['users'].contains(myUid)) {
        _data = chat;
      }
    }
    log(_data.toString());
    log('hellooooooooo');
    return _data;
  }

  static Stream chatMessages(chatId) {
    return chatRef.doc(chatId).collection("messages").orderBy("createdAt", descending: true).snapshots();
  }

  static Stream getChats() {
    return chatRef.where("users", arrayContainsAny: [FirebaseAuth.instance.currentUser.uid]).snapshots();
  }

  static getChatDetails(chatId) async {
    return await chatRef.doc(chatId).get();
  }

  static Future<void> sendMessage(String message, String recieverId, String chatId,
      [String mediaUrl, bool isMedia = false, String isType = "", mediaHash = ""]) async {
    final createdAt = FieldValue.serverTimestamp();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String lastMsg;

    Map messageBody = Map<String, dynamic>();
    messageBody['message'] = message;
    messageBody['isMedia'] = isMedia;
    messageBody['mediaUrl'] = mediaUrl;
    messageBody['createdAt'] = createdAt;
    messageBody['senderId'] = FirebaseAuth.instance.currentUser.uid;
    messageBody['recieverId'] = recieverId;
    messageBody['isType'] = isType;
    messageBody['mediaHash'] = mediaHash;
    messageBody['wasReceived'] = false;

    await chatRef.doc(chatId).collection("messages").add(messageBody);
    chatRef.doc(chatId).update({"lastMsg": message, "createdAt": createdAt});
    // var _tempUser = await DAL.getUserDetails(recieverId);
    // var ee = jsonEncode(_tempUser);
    // FCMNotification.sendNotification(UserModel.user.fullName, message, _tempUser['token'], "MSG", chatId);

    await prefs.setString('last_msg_sent', createdAt.toString());
    lastMsg = createdAt.toString();
    print('last message sent: $lastMsg hey!.');
  }

  static Future<void> blockUser(String chatId) async {
    await chatRef.doc(chatId).update({"isBlocked": true});
    await chatRef.doc(chatId).update({"isBlockedBy": FirebaseAuth.instance.currentUser.uid});
  }

  static Future<void> unblockUser(String chatId) async {
    await chatRef.doc(chatId).update({"isBlocked": false});
    await chatRef.doc(chatId).update({"isBlockedBy": ""});
  }

  static Future<String> uploadMediaToStorage(File file, String path, String userId) async {
    var url;
    try {
      Reference storageReference = _firebaseStorage.child(userId).child(path).child(DateTime.now().millisecondsSinceEpoch.toString());
      UploadTask storageUploadTask = storageReference.putFile(file);
      url = await (await storageUploadTask.whenComplete(() => true)).ref.getDownloadURL();
      return url;
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
    return url;
  }
}
