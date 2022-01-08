import 'package:bitgram/Services/chat_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:bitgram/Services/message_service.dart';

import 'imageMsg.dart';

class MainMessages extends StatefulWidget {
  final chatId;
  const MainMessages({Key key, this.chatId}) : super(key: key);

  @override
  _MainMessagesState createState() => _MainMessagesState();
}

class _MainMessagesState extends State<MainMessages> {

  List toggle = [];

  List setToggle(objects) {
    int i;
    List toggle = [];
    for(i=0; i < objects.length; i++){
      toggle.add(objects[i]['wasReceived']);
    }
    return toggle;
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(top: 5),
        child: StreamBuilder(
          stream: ChatServices.chatMessages(widget.chatId),
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            if (snapshot.hasData) {
              //toggle = setToggle(snapshot.data.docs);

              return snapshot.data.docs.isNotEmpty
                  ? Container(
                child: ListView.builder(
                  reverse: true,
                  shrinkWrap: true,
                  itemCount: snapshot.data.docs.length ?? 0,
                  itemBuilder: (context, index) {
                    toggle = setToggle(snapshot.data.docs);
                    if (snapshot.data.docs[index]['senderId'] == FirebaseAuth.instance.currentUser.uid) {
                      return myChatMsg(
                          text: snapshot.data.docs[index]['message'],
                          isMedia: snapshot.data.docs[index]['isMedia'],
                          isType: snapshot.data.docs[index]['isType'],
                          mediaUrl: snapshot.data.docs[index]['mediaUrl'],
                          hash: snapshot.data.docs[index]['mediaHash']);
                    } else
                      return Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            padding: EdgeInsets.only(
                                left: 8, right: 8, top: 6, bottom: 6),
                            margin: EdgeInsets.only(
                                left: 8, right: 25, top: 3, bottom: 3),
                            decoration: BoxDecoration(
                                color: Colors.grey[500],
                                borderRadius: BorderRadius.all(
                                    Radius.circular(8))),
                            child: new Column(
                                children: [
                                  snapshot.data.docs[index]['isMedia']
                                      ? mediaWidget(
                                      snapshot.data.docs[index]['isType'],
                                      snapshot.data.docs[index]['mediaUrl'],
                                      snapshot.data.docs[index]['mediaHash'])
                                      : Text(
                                      snapshot.data.docs[index]['message'],
                                      style: TextStyle(
                                          color: Colors.white)),
                                  IconButton(
                                      icon: (toggle[index] == true) ? Icon(Icons.favorite,color:Colors.red) : Icon(Icons.favorite_outline),
                                      onPressed: () {
                                        setState(() {
                                          //print(toggle);
                                          print('pressed a heart');
                                          //print(toggle);
                                          updateMsg(widget.chatId, snapshot.data.docs[index].id);
                                          //toggle = setToggle(snapshot.data.docs);
                                          //  snapshot.data.docs[index]['wasRecieved'] = !toggle[index];
                                          //toggle = !snapshot.data.docs[index]['wasReceived'];
                                          print(toggle);
                                          toggle[index] = !toggle[index];
                                          print(toggle);
                                        });
                                      }
                                  )
                                ]
                            ),
                          ),
                        );
                      // return userChatMsg(
                      //     text: snapshot.data.docs[index]['message'],
                      //     isMedia: snapshot.data.docs[index]['isMedia'],
                      //     isType: snapshot.data.docs[index]['isType'],
                      //     mediaUrl: snapshot.data.docs[index]['mediaUrl'],
                      //     hash: snapshot.data.docs[index]['mediaHash']);
                  }, //end itemBuilder
                ),
              )
                  : Container();
            }  else
              return Center(
                child: SizedBox(height: 20, width: 20, child: CircularProgressIndicator()),
              );
          },
        ),
      ),
    );
  }
  Future updateMsg(chatId, messageId) async {
    MessageServices.updateMessage(chatId, messageId);
  }

  Widget myChatMsg({text, bool isMedia, isType, mediaUrl, hash}) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
          padding: EdgeInsets.only(left: 8, right: 8, top: 6, bottom: 6),
          margin: EdgeInsets.only(left: 25, right: 8, top: 3, bottom: 3),
          decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.all(Radius.circular(8))),
          child: isMedia ? mediaWidget(isType, mediaUrl, hash) : Text("$text", style: TextStyle(color: Colors.white))),
    );
  }


  //ORIGINAL
  Widget userChatMsg({text, bool isMedia, isType, mediaUrl, hash}) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
          padding: EdgeInsets.only(left: 8, right: 8, top: 6, bottom: 6),
          margin: EdgeInsets.only(left: 8, right: 25, top: 3, bottom: 3),
          decoration: BoxDecoration(color: Colors.grey[500], borderRadius: BorderRadius.all(Radius.circular(8))),
          child: isMedia ? mediaWidget(isType, mediaUrl, hash) : Text("$text", style: TextStyle(color: Colors.white))),
    );
  }

  Widget mediaWidget(isType, url, hash) {
    switch (isType) {
      // case "AUDIO":
      //   return AudioMsgWidget(url: url, playFunc: player);
      //   break;
      // case "VIDEO":
      //   return VideoMsg(url: url, hash: "");
      //   break;
      case "PICTURE":
        return ImageMsg(url: url, hash: hash);
        break;
      default:
        return Container();
    }
  }
}
