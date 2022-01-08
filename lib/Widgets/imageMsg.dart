import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:blurhash/blurhash.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'mediaView.dart';

class ImageMsg extends StatefulWidget {
  final hash;
  final url;

  const ImageMsg({Key key, this.hash, this.url}) : super(key: key);

  @override
  _ImageMsgState createState() => _ImageMsgState();
}

class _ImageMsgState extends State<ImageMsg> {
  Uint8List bytes;
  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    //bytes = await blurHashDecode(widget.hash);

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? CircularProgressIndicator()
        : Container(
            width: 220,
            height: 300,
            child: Stack(
              children: [
                //Image.memory(bytes),
                GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => MediaView(url: widget.url, type: "PICTURE")));
                  },
                  child: Center(
                    child: Container(
                      padding: EdgeInsets.only(left: 18, right: 18, top: 8, bottom: 8),
                      decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(20)),
                      child: Text("VIEW", style: TextStyle(color: Colors.grey[500], fontSize: 16)),
                    ),
                  ),
                ),
              ],
            ),
          );
  }

  Future<Uint8List> blurHashDecode(hash) async {
    Uint8List imageDataBytes;
    print(hash);
    try {
      imageDataBytes = await BlurHash.decode(hash, 220, 300);
    } on PlatformException catch (e) {
      print(e.message);
    }
    return imageDataBytes;
  }
}
