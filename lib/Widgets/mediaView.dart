import 'package:bitgram/Utils/helper.dart';
import 'package:flutter/material.dart';

class MediaView extends StatefulWidget {
  final url;
  final type;

  const MediaView({Key key, this.url, this.type}) : super(key: key);

  @override
  _MediaViewState createState() => _MediaViewState();
}

class _MediaViewState extends State<MediaView> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(height: Helper.setHeight(context), width: Helper.setWidth(context), child: Image.network(widget.url)),
      //loadingBuilder: (context, child, loadingProgress) => Center(child: SizedBox(height: 35,width: 35, child: CircularProgressIndicator(),),),),
    );
    // : Scaffold(
    //     floatingActionButton: FloatingActionButton(
    //       onPressed: () {
    //         setState(() {
    //           _vController.value.isPlaying ? _vController.pause() : _vController.play();
    //         });
    //       },
    //       child: Icon(
    //         _vController.value.isPlaying ? Icons.pause : Icons.play_arrow,
    //       ),
    //     ),
    //     body: Container(
    //       height: giveHeight(1, context),
    //       width: giveWidth(1, context),
    //       child: Center(
    //         child: _vController.value.isInitialized
    //             ? AspectRatio(
    //                 aspectRatio: _vController.value.aspectRatio,
    //                 child: VideoPlayer(_vController),
    //               )
    //             : Center(child: CircularProgressIndicator()),
    //       ),
    //     ),
    //   );
  }
}
