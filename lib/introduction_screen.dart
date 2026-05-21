import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japan_dev_test_v1/core.dart';
import 'package:japan_dev_test_v1/quiz_screen.dart';
import 'package:video_player/video_player.dart';

class IntroductionScreen extends StatefulWidget {
  final String type;
  final IconData icon;
  const IntroductionScreen({super.key, required this.icon, required this.type});

  @override
  State<IntroductionScreen> createState() => _IntroductionScreenState();
}

class _IntroductionScreenState extends State<IntroductionScreen> {
  String getVideo() {
    switch (widget.type) {
      case "Management":
        return "assets/Management.mp4";
      case "About the Venue":
        return "assets/About_the_Venue.mp4";
      case "Facilities":
        return "assets/Facilities.mp4";
      case "Public Art":
        return "assets/Public_Art.mp4";
      case "Dining & Catering":
        return "assets/Dining&Catering.mp4";
      default:
        return "assets/Management.mp4";
    }
  }

  VideoPlayerController? videoPlayerController;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    videoPlayerController = VideoPlayerController.asset(getVideo());
    videoPlayerController?.initialize().then((_) {
      setState(() {
        _isInitialized = true;
      });
    });
    videoPlayerController?.setVolume(1.0);
    videoPlayerController?.play();
  }

  @override
  void dispose() {
    videoPlayerController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(widget.icon),
            const SizedBox(width: 20),
            Text(widget.type, style: TextStyle(fontSize: 24)),
          ],
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: .all(20),
          child: Center(
            child: Column(
              crossAxisAlignment: .center,
              children: [
                if (_isInitialized)
                  Column(
                    children: [
                      AspectRatio(
                        aspectRatio: videoPlayerController!.value.aspectRatio,
                        child: VideoPlayer(videoPlayerController!),
                      ),
                      VideoProgressIndicator(
                        videoPlayerController!,
                        allowScrubbing: true,
                      ),
                      const SizedBox(height: 60),
                      SizedBox(
                        width: 200,
                        height: 50,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            videoPlayerController!.value.isPlaying
                                ? null
                                : videoPlayerController!.play();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(),
                          ),
                          icon: Icon(Icons.play_arrow),
                          label: Text("Play"),
                        ),
                      ),

                      const SizedBox(height: 10),
                      SizedBox(
                        key: Key("pause"),
                        width: 200,
                        height: 50,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            videoPlayerController!.value.isPlaying
                                ? videoPlayerController!.pause()
                                : null;
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(),
                          ),
                          icon: Icon(Icons.pause),
                          label: Text("Pause"),
                        ),
                      ),

                      const SizedBox(height: 10),
                      SizedBox(
                        key: Key("replay"),
                        width: 200,
                        height: 50,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).clearSnackBars();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Replay."),
                                duration: const Duration(milliseconds: 500),
                              ),
                            );
                            videoPlayerController!.seekTo(Duration.zero);
                            videoPlayerController!.play();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(),
                          ),
                          icon: Icon(Icons.replay),
                          label: Text("Replay"),
                        ),
                      ),

                      const SizedBox(height: 10),
                      SizedBox(
                        key: Key("next"),
                        width: 200,
                        height: 50,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            if (Core.testMode ||
                                videoPlayerController!.value.isCompleted) {
                              Get.to(
                                QuizScreen(
                                  icon: widget.icon,
                                  type: widget.type,
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Please watch the video fully"),
                                  duration: const Duration(milliseconds: 500),
                                ),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(),
                          ),
                          icon: Icon(Icons.forward),
                          label: Text("Next"),
                        ),
                      ),
                    ],
                  )
                else
                  Center(child: const CircularProgressIndicator()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
