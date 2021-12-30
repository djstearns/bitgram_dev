import 'package:bitgram/Configs/colors.dart';
import 'package:bitgram/Configs/layout.dart';
import 'package:bitgram/Services/chat_service.dart';
import 'package:bitgram/Utils/helper.dart';
import 'package:bitgram/Widgets/custom_button.dart';
import 'package:flutter/material.dart';

import 'Home/home_screen.dart';

class OtherProfileScreen extends StatelessWidget {
  final String username;
  final String email;
  final bool otherBlockedMe;
  final String chatID;
  final bool isBlocked;
  const OtherProfileScreen({Key key, this.username, this.email, this.otherBlockedMe, this.chatID, this.isBlocked}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: GestureDetector(
              onTap: () async {

                bool _res = false;
                _res = await Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => OtherProfileScreen(

                        )));

                if (_res != null) {
                  Navigator.pop(context);
                } else if (_res == null) {
                  _res = false;
                }
              },
              child: Text("Details")),
        ),
        body: Container(
          margin: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Profile Details",
                style: headingTextStyle.copyWith(color: primaryColor),
              ),
              SizedBox(
                height: baseMargin,
              ),
              Text(
                "Username: $username",
                style: highTextStyle.copyWith(color: Colors.black),
              ),
              // Text(
              //   "Email: Johndoe@gmail.com",
              //   style: highTextStyle.copyWith(color: Colors.black),
              // ),
              SizedBox(
                height: baseMargin,
              ),
              Center(
                child: CustomButton(
                  color: otherBlockedMe ? Colors.grey[300] : null,
                  text: otherBlockedMe ? (isBlocked ? "Block User" : "Unblock") : (isBlocked ? "Unblock" : "Block User"),
                  onTap: () async {
                    if (!otherBlockedMe) {
                      if (isBlocked) {
                        await ChatServices.unblockUser(chatID);
                        Navigator.pop(context, true);
                      } else {
                        await ChatServices.blockUser(chatID);
                        Navigator.pop(context, true);
                      }
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
