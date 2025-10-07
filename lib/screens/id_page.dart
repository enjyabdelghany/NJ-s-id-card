import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:mi_card/components/card.dart';
import 'package:mi_card/screens/GreenCart_screen.dart';
import '../components/patternCircle.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../components/constant.dart';
import 'package:url_launcher/url_launcher.dart';

class Id extends StatelessWidget {
  static const String id = 'id';

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Kwhite,
      body: Stack(
        children: [
          //decoration
          Positioned(
            top: MediaQuery.of(context).size.width * 0.5,
            right: MediaQuery.of(context).size.width * 0.08,
            left: MediaQuery.of(context).size.width * 0.08,

            child: PatternCircle(
              size: 360,
              backgroundColor: Kred.withOpacity(0.4),
              lineColor: Kwhite,
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.width * 0.7,
            left: -(MediaQuery.of(context).size.width * 0.3),
            child: CircleAvatar(radius: 125, backgroundColor: Kred),
          ),

          Positioned.fill(
            child: ScrollConfiguration(
              behavior: ScrollBehavior().copyWith(overscroll: false),

              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    SizedBox(height: 70),

                    //Personal Info Header: name, professional title, and academic affiliation.
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Enjy Abd El Ghany',
                              style: TextStyle(
                                fontFamily: 'InknutAntiqua',
                                fontSize: 18.0,
                                color: Colors.black,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.filter_vintage_outlined,
                                  color: Colors.black,
                                  size: 10.0,
                                ),

                                Text(
                                  'Flutter Developer | \nFresh Graduate 2025',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: 1,
                                  ),
                                ),

                                Icon(
                                  Icons.filter_vintage_outlined,
                                  color: Colors.black,
                                  size: 10.0,
                                ),
                              ],
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Container(
                              height: 45,
                              child: Image.asset('assets/sams.png'),
                            ),
                            Text(
                              'Sams academy',
                              style: TextStyle(
                                fontFamily: 'InknutAntiqua',
                                fontSize: 14.0,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.25),

                    //pp
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        // shadow
                        ImageFiltered(
                          imageFilter: ImageFilter.blur(
                            sigmaX: 10.5,
                            sigmaY: 10.5,
                          ),
                          child: Image.asset(
                            'assets/pp.png',
                            width: MediaQuery.of(context).size.width * 0.9,
                            // height:MediaQuery.of(context).size.height * 0.8 ,
                            color: Kred.withOpacity(0.4),
                            colorBlendMode: BlendMode.srcATop,
                          ),
                        ),

                        //main image
                        Image.asset(
                          'assets/pp.png',
                          width: MediaQuery.of(context).size.width * 0.9,
                          // height:MediaQuery.of(context).size.height * 0.8 ,
                          fit: BoxFit.contain,
                        ),
                      ],
                    ),

                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.55,
                      child: Divider(color: Kred, thickness: 1.8, height: 50),
                    ),

                    //contact info
                    card(
                      icon: FontAwesomeIcons.github,
                      title: 'enjyabdelghany',
                      onTap:
                          () => _launchUrl('https://github.com/enjyabdelghany'),
                    ),
                    card(
                      icon: FontAwesomeIcons.linkedin,
                      title: 'Enjy Abdelghany',
                      onTap:
                          () => _launchUrl(
                            'https://www.linkedin.com/in/enjyabdelghany/',
                          ),
                    ),
                    card(
                      icon: Icons.mail_rounded,
                      title: 'enjyabdelghanyy@gmail.com',
                      onTap:
                          () => _launchUrl(
                            'mailto:enjyabdelghanyy@gmail.com?subject=Hello%20Enjy&body=Hi,%20I%20would%20like%20to%20connect%20with%20you',
                          ),
                    ),
                    card(
                      icon: FontAwesomeIcons.mobile,
                      title: '+201125974848',
                      onTap: () => _launchUrl('tel:+201125974848'),
                    ),
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 2.0,
                      shadowColor: Colors.black45,
                      margin: EdgeInsets.symmetric(
                        vertical: 10.0,
                        horizontal: 25.0,
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        gradient: LinearGradient(
                          colors: [Colors.white, Colors.grey.shade100],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                        child: ListTile(
                          leading: Image.asset('assets/logo.png', scale: 19),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'GreenCart',
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontFamily: 'SourceCodePro',
                                  fontSize: 15.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '"Grad project"',
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontFamily: 'SourceCodePro',
                                  fontSize: 10.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          subtitle: Text(
                            'Tap for more info',
                            style: TextStyle(fontSize: 12),
                          ),
                          onTap: () {
                            Navigator.pushNamed(context, GreenCartInfoScreen.id);
                          },
                        ),
                      ),
                    ),

                    SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
