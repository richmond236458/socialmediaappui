

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class VideoPostWidget extends StatefulWidget {
  final String videoPath;
  const VideoPostWidget({super.key, required this.videoPath});

  @override
  State<VideoPostWidget> createState() => _VideoPostWidgetState();
}

class _VideoPostWidgetState extends State<VideoPostWidget> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();


    _controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.videoPath),
    )..initialize().then((_) {

      setState(() {});
      _controller.setLooping(true);
      _controller.play();
    }).catchError((error) {
      print("Video Error: $error");
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Kung hindi pa initialized, loading spinner muna
    if (!_controller.value.isInitialized) {
      return const SizedBox(
        height: 300,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return AspectRatio(
      aspectRatio: _controller.value.aspectRatio,
      child: VideoPlayer(_controller),
    );
  }
}