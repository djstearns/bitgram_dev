import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

//UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel {
  String username;
  String email;
  String uid;
  List friends;

  static final UserModel _userModel = UserModel._internal();
  //UserModel({this.username, this.email, this.uid});

  factory UserModel() {
    return _userModel;
  }
  UserModel._internal();

  // factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
  //     username: json['username'], email: json['email'], uid: json['uid']);

  Map<String, dynamic> toJson() => {
        "username": username,
        "email": email,
        "uid": uid,
        "friends":friends
      };
}
