import 'package:bitgram/Configs/colors.dart';
import 'package:bitgram/Configs/layout.dart';
import 'package:bitgram/Services/auth_services.dart';
import 'package:bitgram/Services/chat_service.dart';
import 'package:bitgram/Services/users_users_service.dart';
import 'package:bitgram/Src/conversation_screen.dart';
import 'package:bitgram/Utils/helper.dart';
import 'package:bitgram/Widgets/custom_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:bitgram/Src/add_profile.dart';

import 'package:firebase_messaging/firebase_messaging.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({Key key}) : super(key: key);

  @override
  _ContactsScreenState createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  var currentUserId;
  var friends;
  FirebaseMessaging messaging;
  String notificationText;

  Future<void> _messageHandler(RemoteMessage message) async {
    print('background message ${message.notification.body}');
  }

  @override
  void initState() {
    super.initState();
    init();
  }

  init() async {
    var user = await AuthServices.getCurrentUser();
    if (user != null) {
      setState(() {
        currentUserId = user.uid;
      });
    }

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
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
              // showModalBottomSheet<void>(
              //   context: context,
              //   builder: (BuildContext context) {
              //     return Container(
              //       height: 200,
              //       color: Colors.amber,
              //       child: Center(
              //         child: Column(
              //           mainAxisAlignment: MainAxisAlignment.center,
              //           mainAxisSize: MainAxisSize.min,
              //           children: <Widget>[
              //             const Text('Modal BottomSheet'),
              //             ElevatedButton(
              //               child: const Text('Close BottomSheet'),
              //               onPressed: () => Navigator.pop(context),
              //             )
              //           ],
              //         ),
              //       ),
              //     );
              //   },
              // );
              Helper.toScreen(context,AddProfileScreen());
          }, //end onPress
          label: const Text(''),
          icon: const Icon(Icons.add),
          backgroundColor: Colors.blue,
        ),
        body: Container(
          height: Helper.setHeight(context),
          width: Helper.setWidth(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.all(20),
                child: Text(
                  "Contacts",
                  style: headingTextStyle.copyWith(color: primaryColor),
                ),
              ),
              SizedBox(
                height: baseMargin,
              ),
              StreamBuilder(
                  //stream: AuthServices.userRef
                      //.where('uid', isNotEqualTo: currentUserId)
                      //.where(friends, arrayContainsAny: [currentUserId])
                      //.snapshots(),
                  stream: UseruServices.useruRef
                      .where('user_id', isEqualTo: currentUserId)
                      .snapshots(),
                  builder: (context, snapshot) {
                    //print(snapshot.data.docs.length);
                    //print(snapshot.toString());
                    //print('Hello August!');
                    if (!snapshot.hasData &&
                        snapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                    return snapshot.data.docs.length == 0
                        ? Center(
                      child: Container(
                        height: 200,
                        width: 200,
                        decoration: BoxDecoration(
                            color: Colors.grey.withOpacity(0.3)),
                        child: Center(
                            child: Text(
                              "No Users right now",
                              style: TextStyle(
                                  fontWeight: FontWeight.w500, fontSize: 15),
                            )),
                      ),
                    )
                        : Expanded(
                      child: ListView.builder(
                          itemCount: snapshot.data.docs.length,
                          itemBuilder: (context, index) {
                            final recieverId =
                            snapshot.data.docs[index]['user_id'];
                            final username =
                            snapshot.data.docs[index]['email'];
                            bool isBlocked = false;
                            String isBlockedBy = "";
                            return CustomListTile(
                              title: username,
                              subtitle: snapshot.data.docs[index]
                              ['email'],
                              onTap: () async {
                                String chatId;
                                var _data = await ChatServices.getChat(
                                    recieverId);

                                if (_data != null) {
                                  chatId = _data.id;
                                  isBlocked = _data['isBlocked'];
                                  isBlockedBy = _data['isBlockedBy'];
                                } else {
                                  chatId = await ChatServices.initChat(
                                      recieverId);
                                  isBlocked = false;
                                  isBlockedBy = "";
                                }
                                Helper.toScreen(
                                    context,
                                    ConversationScreen(
                                      reciverId: recieverId,
                                      recieverName: username,
                                      chatId: chatId,
                                      isBlocked: isBlocked,
                                      isBlockedBy: isBlockedBy,
                                      wasReceived: null
                                    ));
                              },
                            );
                          }),
                    );
                  })
            ],
          ),
        ),
      ),
    );
  }
}
