import 'package:bitgram/Configs/colors.dart';
import 'package:bitgram/Configs/layout.dart';
import 'package:bitgram/Services/chat_service.dart';
import 'package:bitgram/Src/conversation_screen.dart';
import 'package:bitgram/Utils/helper.dart';
import 'package:bitgram/Widgets/custom_list_tile.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({Key key}) : super(key: key);

  @override
  _MessagesScreenState createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          height: Helper.setHeight(context),
          width: Helper.setWidth(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.all(20),
                child: Text(
                  "Messages",
                  style: headingTextStyle.copyWith(color: primaryColor),
                ),
              ),
              SizedBox(
                height: baseMargin,
              ),
              Expanded(
                child: StreamBuilder(
                    stream: ChatServices.getChats(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData &&
                          snapshot.connectionState == ConnectionState.waiting) {
                        return Center(
                          child: CircularProgressIndicator(),
                        );
                      } else {
                        return snapshot.data.docs.length == 0
                            ? Center(
                                child: Container(
                                  height: 200,
                                  width: 200,
                                  decoration: BoxDecoration(
                                      color: Colors.grey.withOpacity(0.3)),
                                  child: Center(
                                      child: Text(
                                    "No Messages right now",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 15),
                                  )),
                                ),
                              )
                            : ListView.builder(
                                itemCount: snapshot.data.docs.length,
                                itemBuilder: (context, index) {
                                  final lastMsg = snapshot.data.docs[index]
                                      .data()['lastMsg'];
                                  final recieverId = snapshot.data.docs[index]
                                      .data()['users'] as List
                                    ..removeWhere((element) =>
                                        element ==
                                        FirebaseAuth.instance.currentUser.uid);
                                  final chatid = snapshot.data.docs[index].id;
                                  final isBlocked =
                                      snapshot.data.docs[index]['isBlocked'];
                                  final isBlockedBy =
                                      snapshot.data.docs[index]['isBlockedBy'];
                                  final recieverData = snapshot.data.docs[index]
                                          .data()['userNames']
                                      ['${recieverId.first}'];
                                  print(recieverData);
                                  return CustomListTile(
                                    title: "$recieverData",
                                    subtitle: lastMsg == null ? "" : "$lastMsg",
                                    onTap: () {
                                      Helper.toScreen(
                                          context,
                                          ConversationScreen(
                                            chatId: chatid,
                                            recieverName: recieverData,
                                            reciverId: recieverId.first,
                                            isBlocked: isBlocked,
                                            isBlockedBy: isBlockedBy,
                                          ));
                                    },
                                  );
                                });
                      }
                    }),
              )
            ],
          ),
        ),
      ),
    );
  }
}
