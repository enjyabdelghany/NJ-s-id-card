import 'package:flutter/material.dart';
import 'package:mi_card/components/constant.dart';
import 'package:mi_card/screens/id_page.dart';
import 'package:video_player/video_player.dart';
import 'package:mi_card/components/ExpandableInfoCard.dart';
import 'package:loading_indicator/loading_indicator.dart';


class GreenCartInfoScreen extends StatefulWidget {
  static const String id = 'GreenCart';

  @override
  _GreenCartInfoScreenState createState() => _GreenCartInfoScreenState();
}

class _GreenCartInfoScreenState extends State<GreenCartInfoScreen> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset('assets/GreenCart.mp4')
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          //decorations
          Positioned(
            bottom: 20,
            right: 0,
            child: Image.asset('assets/leafbg3.png', scale: 3),
          ),
          Positioned(
            top: 0,
            left: 0,
            child: Image.asset('assets/leafbg4.png', scale: 5),
          ),

          //bg
          Container(
            decoration: BoxDecoration(
              color: Color(0xffede7d5).withOpacity(0.5),
              image: DecorationImage(
                image: AssetImage('assets/bg.png'),
                fit: BoxFit.cover,
                opacity: 0.2,
              ),
            ),
          ),
          //back button
          Positioned(
            top: MediaQuery.of(context).size.height * 0.05,
            left: MediaQuery.of(context).size.width * 0.05,
            child: GestureDetector(
              child: Icon(
                Icons.arrow_back_ios,
                color: Colors.black54,
                shadows: [
                  BoxShadow(
                    blurRadius: 5,
                    offset: Offset(0, 0),
                    color: Colors.black54.withOpacity(0.5),
                  ),
                ],
              ),
              onTap: () {
                Navigator.pushNamed(context, Id.id);
              },
            ),
          ),

          //project info
          Positioned.fill(
            top: MediaQuery.of(context).size.height * 0.65,
            child: ScrollConfiguration(
              behavior: ScrollBehavior().copyWith(overscroll: false),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 40),
                    ExpandableInfoCard(
                      title: "About Green Cart",
                      description:
                          "Green Cart is my graduation project, an eco-friendly shopping app "
                          "that designed to promote sustainable shopping by helping users make eco-conscious decisions."
                          "by: \n- calculating product with eco-scores, \n-tracks personal environmental impact,"
                          "\n-rewards users for green behavior. "
                          "\n-and even schedule recycling appointments. ",
                    ),
                    ExpandableInfoCard(
                      title: "Used tools",
                      description:
                          "1. Flutter: \n    • Cross-platform mobile app development (Android & iOS) \n    • Enables a consistent and smooth user interface "
                          "\n\n2. Firebase: \n    • we uese \n        i.Firebase Authentication\n        ii.Cloud Firestore \n        iii.Firebase Storage"
                          "\n\n3. Google Maps API \n     • Used for location services and scheduling recycling pickups\n     • Helps users manage addresses and logistics easily"
                          "\n\n4. AI Chat API (OpenAI / Custom NLP)‘Gemini’\n     • Provides an intelligent assistant to answer user queries and give recycling tips"
                          "\n\n5. Proto.io \n     • Used for designing UI/UX mockups and early prototypes\n",
                    ),
                  ],
                ),
              ),
            ),
          ),

          //video
          Positioned.fill(
            top: MediaQuery.of(context).size.height * 0.1,
            bottom: MediaQuery.of(context).size.height * 0.35,
            child:
                _controller.value.isInitialized
                    ? Container(
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height * 0.45,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 1,
                            offset: Offset(0, 2),
                            color: Colors.black.withOpacity(0.2),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(20),
                        color: Color(0xffede7d5),
                      ),

                      child: Padding(
                        padding:EdgeInsets.symmetric(
                          horizontal: 80,
                          vertical: 10,
                        ),

                        child: Center(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: AspectRatio(
                              aspectRatio: _controller.value.aspectRatio,
                              child: VideoPlayer(_controller),
                            ),
                          ),
                        ),
                      ),
                    )
                    : Container(
                      height: MediaQuery.of(context).size.height * 0.45,
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 1,
                            offset: Offset(0, 2),
                            color: Colors.black.withOpacity(0.2),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(20),
                        gradient: const LinearGradient(
                          colors: [Colors.black12, Colors.black26],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),

                      child:Center(
                        child: LoadingIndicator(
                          strokeWidth: 4,
                          pathBackgroundColor: Color(0xff22553e),
                          indicatorType: Indicator. ballClipRotateMultiple,
                          colors: [Color(0xff557851) ],
                        ),
                      ),
                    ),
          ),

          //logo
          Positioned(
            top: MediaQuery.of(context).size.height * 0.05,
            left: 165,
            right: 165,
            child: Container(
              height: 80,
              width: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(400),
                color: Color(0xffede7d5),
              ),
              child: Image.asset('assets/logo.png', scale: 12),
            ),
          ),

          //control button
          Positioned(
            top: MediaQuery.of(context).size.height * 0.62,
            left: 0,
            right: 0,
            child: Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff343020),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                icon: Icon(
                  _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
                  color: Kwhite,
                  size: 25,
                ),
                label: Text(
                  _controller.value.isPlaying ? "Pause Video" : "Play Video",
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: 'InknutAntiqua',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                  setState(() {
                    _controller.value.isPlaying
                        ? _controller.pause()
                        : _controller.play();
                  });
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
