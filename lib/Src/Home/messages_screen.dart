import 'package:bitgram/Configs/colors.dart';
import 'package:bitgram/Configs/layout.dart';
import 'package:bitgram/Services/chat_service.dart';
import 'package:bitgram/Src/conversation_screen.dart';
import 'package:bitgram/Utils/helper.dart';
import 'package:bitgram/Widgets/custom_list_tile.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({Key key}) : super(key: key);

  @override
  _MessagesScreenState createState() => _MessagesScreenState();
}

Future<void> _messageHandler(RemoteMessage message) async {
  print('background message ${message.notification.body}');
}

class _MessagesScreenState extends State<MessagesScreen> {
  FirebaseMessaging messaging;
  String notificationText;

  void init() async {
    WidgetsFlutterBinding.ensureInitialized();
    FirebaseMessaging.onBackgroundMessage(_messageHandler);
    WidgetsFlutterBinding.ensureInitialized();
    FirebaseMessaging.onBackgroundMessage(_messageHandler);
    print('testing!!');
    messaging = FirebaseMessaging.instance;
    messaging.subscribeToTopic("messaging");
    messaging.getToken().then((value) {
      print(value);
    });
    FirebaseMessaging.onMessage.listen((RemoteMessage event) {
      print("message recieved");
      print(event.notification.body);
      print(event.data.values);
      showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text("Notification"),
              content: Text(event.notification.body),
              actions: [
                TextButton(
                  child: Text("Ok"),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                )
              ],
            );
          });
    });
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      print('Message clicked!');
    });
  }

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
