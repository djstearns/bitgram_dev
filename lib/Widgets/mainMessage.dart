import 'package:bitgram/Services/chat_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'imageMsg.dart';

class MainMessages extends StatelessWidget {
  final chatId;

  const MainMessages({Key key, this.chatId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(top: 5),
        child: StreamBuilder(
          stream: ChatServices.chatMessages(chatId),
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            if (snapshot.hasData) {
              return snapshot.data.docs.isNotEmpty
                  ? Container(
                      child: ListView.builder(
                        reverse: true,
                        shrinkWrap: true,
                        itemCount: snapshot.data.docs.length ?? 0,
                        itemBuilder: (context, index) {
                          if (snapshot.data.docs[index]['senderId'] == FirebaseAuth.instance.currentUser.uid) {
                            return myChatMsg(
                                text: snapshot.data.docs[index]['message'],
                                isMedia: snapshot.data.docs[index]['isMedia'],
                                isType: snapshot.data.docs[index]['isType'],
                                mediaUrl: snapshot.data.docs[index]['mediaUrl'],
                                hash: snapshot.data.docs[index]['mediaHash']);
                          } else
                            return userChatMsg(
                                text: snapshot.data.docs[index]['message'],
                                isMedia: snapshot.data.docs[index]['isMedia'],
                                isType: snapshot.data.docs[index]['isType'],
                                mediaUrl: snapshot.data.docs[index]['mediaUrl'],
                                hash: snapshot.data.docs[index]['mediaHash']);
                        },
                      ),
                    )
                  : Container();
            } else
              return Center(
                child: SizedBox(height: 20, width: 20, child: CircularProgressIndicator()),
              );
          },
        ),
      ),
    );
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
