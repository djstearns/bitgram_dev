import 'dart:io';

import 'package:bitgram/Configs/colors.dart';
import 'package:bitgram/Configs/layout.dart';
import 'package:bitgram/Services/chat_service.dart';
import 'package:bitgram/Src/other_profile_screen.dart';
import 'package:bitgram/Utils/helper.dart';
import 'package:bitgram/Widgets/mainMessage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'package:shared_preferences/shared_preferences.dart';


class ConversationScreen extends StatefulWidget {
  final reciverId;
  final recieverName;
  final chatId;
  final bool wasReceived;
  final bool isBlocked;
  final String isBlockedBy;

  const ConversationScreen(
      {Key key,
      @required this.reciverId,
      @required this.recieverName,
      @required this.chatId,
      @required this.isBlocked,
       this.wasReceived,
      this.isBlockedBy})
      : super(key: key);


  @override
  _ConversationScreenState createState() => _ConversationScreenState();

}

class _ConversationScreenState extends State<ConversationScreen> {

  Future<SharedPreferences> prefs = SharedPreferences.getInstance();

  final TextEditingController _messageControler = TextEditingController();
  String uid;
  int canSendMsg;
  @override
  void initState() {
    super.initState();
    readData();
    init();
  }


  init() async {
    print("RECIEVER ID : ${widget.reciverId}");
    uid = FirebaseAuth.instance.currentUser.uid;

  }

  void readData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String lastDte;
    DateTime lastMsg;
    int wkdy;
    int f;
    lastDte = prefs.getString('last_msg_sent');
    if ( lastDte == null) {
      setState(() => canSendMsg = 1);
      print('what');
    }
    else {
      print('last message sent: $lastDte.');
      lastMsg = DateTime.parse(lastDte);
      print(lastMsg);
      //if it has been 24 hours OR if it is the next weekday
      wkdy = lastMsg.weekday;
      print(wkdy);
      print(DateTime.now().difference(lastMsg).inHours);
      print(DateTime.now().difference(lastMsg).inDays);
      if ((DateTime.now().difference(lastMsg).inHours >= 24) ||
          (DateTime.now().difference(lastMsg).inDays >= 1)) {
        print('can send!');
        f = 1;
      } else {
        print('cant send');
        f = 0;
      }
      setState(() => canSendMsg = f);
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: GestureDetector(
            onTap: () async {
              bool otherBlockedMe = false;
              if (widget.isBlockedBy != "") {
                if (widget.isBlockedBy != widget.reciverId) {
                  otherBlockedMe = false;
                } else {
                  otherBlockedMe = true;
                }
              }
              bool _res = false;
              _res = await Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => OtherProfileScreen(
                            email: "",
                            username: "${widget.recieverName}",
                            otherBlockedMe: otherBlockedMe,
                            chatID: widget.chatId,
                            isBlocked: widget.isBlocked,
                            //wasReceived: widget.wasReceived
                          )));

              if (_res != null) {
                Navigator.pop(context);
              } else if (_res == null) {
                _res = false;
              }
            },
            child: Text("${widget.recieverName}")),
      ),
      body: Container(
        height: Helper.setHeight(context),
        width: Helper.setWidth(context),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              child: MainMessages(chatId: widget.chatId),
            ),
            widget.isBlocked
                ? Container(
                  height: Helper.setHeight(context, height: 0.06),
                  color: Colors.grey[300],
                  child: Center(
                  child: Text(
                      "You can't reply to this conversation anymore")),
                  ):
                    //canSendMsg == 1 ?
                    1 == 1 ?
                    Container(
                    margin: EdgeInsets.only(left: 5),
                    decoration: BoxDecoration(
                        border:
                            Border(top: BorderSide(color: Colors.grey[300]))),
                    height: Helper.setHeight(context, height: 0.06),
                    width: double.infinity,
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                              isDismissible: false,
                              backgroundColor: Colors.transparent,
                              context: context,
                              builder: (context) => selectionModalSheet(),
                            );
                          },
                          child: Container(
                            margin: EdgeInsets.only(left: 2),
                            child: Icon(
                              Icons.collections,
                              size: 25,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: baseMargin - 10,
                        ),
                        Expanded(
                          child: Container(
                            margin: EdgeInsets.only(left: 5, right: 5),
                            height: 50,
                            child: TextField(
                              controller: _messageControler,
                              decoration: InputDecoration(
                                hintText: "Write Message",
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ),
                        TextButton(
                            onPressed: () async {
                              String _message = _messageControler.value.text;
                              if (_message != "") {
                                _message = _message.trim();
                              }
                              ChatServices.sendMessage(
                                  _message, widget.reciverId, widget.chatId);
                              _messageControler.clear();
                            },
                            child: Text(
                              "Send",
                              style:
                                  TextStyle(color: primaryColor, fontSize: 16),
                            ))
                      ],
                    ),
                  )
                  :Container(
                    height: Helper.setHeight(context, height: 0.06),
                    color: Colors.grey[300],
                    child: Center(
                        child: Text(
                            "You already sent a message today!")),
                  )
          ],
        ),
      ),
    );
  }

  Widget selectionModalSheet() {
    bool isLoading = false;
    return StatefulBuilder(builder: (BuildContext context, setState) {
      return Container(
        margin: EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              height: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white,
              ),
              child: isLoading
                  ? Container(
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    )
                  : Column(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () async {
                              XFile file = await getCameraImage();
                              if (file != null) {
                                setState(() {
                                  isLoading = true;
                                });

                                File _file = File(file.path);
                                await sendImage(_file);
                              }
                              Navigator.pop(context, true);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                          color: Colors.black, width: 0.5))),
                              margin: EdgeInsets.only(top: 8),
                              child: Center(
                                  child: Text(
                                'Take a Picture',
                                style: TextStyle(
                                    fontSize: 18, color: Colors.black),
                              )),
                            ),
                          ),
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: () async {
                              XFile file = await getGalleryImage();
                              if (file != null) {
                                setState(() {
                                  isLoading = true;
                                });
                                File _file = File(file.path);
                                await sendImage(_file);
                              }
                              Navigator.pop(context, true);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                          color: Colors.black, width: 0.5))),
                              margin: EdgeInsets.only(top: 8),
                              child: Center(
                                  child: Text(
                                'Choose an Image',
                                style: TextStyle(
                                    fontSize: 18, color: Colors.black),
                              )),
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
            SizedBox(height: 5),
            Container(
              height: 60,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20), color: Colors.white),
              child: InkWell(
                onTap: () {
                  if (!isLoading) Navigator.pop(context, true);
                },
                child: Container(
                  decoration: BoxDecoration(
                      border: Border(
                          bottom: BorderSide(color: Colors.black, width: 0.5))),
                  margin: EdgeInsets.only(top: 8),
                  child: Center(
                      child: Text(
                    'Cancel',
                    style: TextStyle(
                        fontSize: 18,
                        color: Colors.blue,
                        fontWeight: FontWeight.bold),
                  )),
                ),
              ),
            )
          ],
        ),
      );
    });
  }

  Future<void> sendImage(File file) async {
    String _url =
        await ChatServices.uploadMediaToStorage(file, "full", widget.chatId);
    ChatServices.sendMessage("Sent an image", widget.reciverId, widget.chatId,
        _url, true, "PICTURE", "LEE{@L4U8wInXpv{.TtTM|o|.T8^");

    //LEE{@L4U8wInXpv{.TtTM|o|.T8^
  }

  Future<XFile> getGalleryImage() async {
    XFile item;
    item = await ImagePicker()
        .pickImage(source: ImageSource.gallery, imageQuality: 40);
    return item;
  }

  Future<XFile> getCameraImage() async {
    XFile item;
    item = await ImagePicker()
        .pickImage(source: ImageSource.camera, imageQuality: 40);
    return item;
  }

  Future<PickedFile> getCameraVideo() async {
    PickedFile item;
    item = await ImagePicker().getVideo(source: ImageSource.camera);
    return item;
  }
}
