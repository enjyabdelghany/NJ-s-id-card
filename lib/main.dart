import 'package:flutter/material.dart';
import 'package:mi_card/screens/GreenCart_screen.dart';
import 'screens/id_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //   home: Scaffold(
      //     backgroundColor: Color(0xffF2F2F4),
      //     body: Stack(
      //       children: [
      //         //decoration
      //         Positioned(
      //           top: MediaQuery.of(context).size.width * 0.5,
      //           right: MediaQuery.of(context).size.width * 0.08,
      //           left: MediaQuery.of(context).size.width * 0.08,
      //
      //           child: PatternCircle(
      //             size: 360,
      //             backgroundColor: Color(0xffFC2244).withOpacity(0.4),
      //             lineColor: Color(0xffF2F2F4),
      //           ),
      //         ),
      //         Positioned(
      //           top: MediaQuery.of(context).size.width * 0.7,
      //           left: -(MediaQuery.of(context).size.width * 0.3),
      //           child: CircleAvatar(
      //             radius: 125, // نص القطر = نصف الـ width/height
      //             backgroundColor: Color(0xffFC2244),
      //           ),
      //         ),
      //
      //         Positioned.fill(
      //           child: ScrollConfiguration(
      //             behavior: ScrollBehavior().copyWith(overscroll: false),
      //
      //             child: SingleChildScrollView(
      //               child: Column(
      //                 mainAxisAlignment: MainAxisAlignment.spaceAround,
      //                 children: [
      //                   SizedBox(height: 70),
      //
      //                   Row(
      //                     mainAxisAlignment: MainAxisAlignment.spaceAround,
      //                     children: [
      //                       Column(
      //                         crossAxisAlignment: CrossAxisAlignment.start,
      //                         children: [
      //                           Text(
      //                             'Enjy Abd El Ghany',
      //                             style: TextStyle(
      //                               fontFamily: 'InknutAntiqua',
      //                               fontSize: 18.0,
      //                               color: Colors.black,
      //                             ),
      //                           ),
      //                           Row(
      //                             mainAxisAlignment: MainAxisAlignment.center,
      //                             children: [
      //                               Icon(
      //                                 Icons.filter_vintage_outlined,
      //                                 color: Colors.black,
      //                                 size: 10.0,
      //                               ),
      //
      //                               Text(
      //                                 'Fresh Graduate',
      //                                 style: TextStyle(
      //                                   fontSize: 14.0,
      //                                   color: Colors.black,
      //                                   fontWeight: FontWeight.w400,
      //                                   letterSpacing: 2,
      //                                 ),
      //                               ),
      //
      //                               Icon(
      //                                 Icons.filter_vintage_outlined,
      //                                 color: Colors.black,
      //                                 size: 10.0,
      //                               ),
      //                             ],
      //                           ),
      //                         ],
      //                       ),
      //                       Column(
      //                         children: [
      //                           Container(
      //                             height: 45,
      //                             child: Image.asset('assets/sams.png'),
      //                           ),
      //                           Text(
      //                             'Sams academy',
      //                             style: TextStyle(
      //                               fontFamily: 'InknutAntiqua',
      //                               fontSize: 14.0,
      //                               color: Colors.black,
      //                             ),
      //                           ),
      //                         ],
      //                       ),
      //                     ],
      //                   ),
      //
      //                   SizedBox(
      //                     height: MediaQuery.of(context).size.height * 0.25,
      //                   ),
      //                   Stack(
      //                     alignment: Alignment.center,
      //                     children: [
      //                       // ظل ناعم عن طريق Gaussian Blur
      //                       ImageFiltered(
      //                         imageFilter: ImageFilter.blur(
      //                           sigmaX: 8.5,
      //                           sigmaY: 8.5,
      //                         ),
      //                         child: Image.asset(
      //                           'assets/pp.png',
      //                           width: MediaQuery.of(context).size.width * 0.9,
      //                           color: Color(
      //                             0xffec1b3b,
      //                           ).withOpacity(0.4), // لون الظل
      //                           colorBlendMode: BlendMode.srcATop,
      //                         ),
      //                       ),
      //                       // الصورة الأصلية فوق
      //                       Image.asset(
      //                         'assets/pp.png',
      //                         width: MediaQuery.of(context).size.width * 0.9,
      //                         fit: BoxFit.contain,
      //                       ),
      //                     ],
      //                   ),
      //
      //                   // Container( width: MediaQuery.of(context).size.width*0.9, child: Image.asset('assets/pp.png'), ),
      //                   SizedBox(
      //                     width: MediaQuery.of(context).size.width * 0.55,
      //                     child: Divider(
      //                       color: Color(0xffFC2244),
      //                       thickness: 1.7,
      //                       height: 50,
      //                     ),
      //                   ),
      //                   Card(
      //                     elevation: 2.0,
      //                     shadowColor: Colors.black,
      //                     margin: EdgeInsets.symmetric(
      //                       vertical: 10.0,
      //                       horizontal: 25.0,
      //                     ),
      //                     child: Padding(
      //                       padding: const EdgeInsets.all(5.0),
      //                       child: ListTile(
      //                         leading: Icon(Icons.mail, color: Color(0xffFC2244)),
      //                         title: Text(
      //                           'enjyabdelghanyy@gmail.com',
      //                           style: TextStyle(
      //                             color: Color(0xffFC2244),
      //                             fontFamily: 'SourceCodePro',
      //                             fontSize: 15.0,
      //                             fontWeight: FontWeight.bold,
      //                           ),
      //                         ),
      //                       ),
      //                     ),
      //                   ),
      //                   Card(
      //                     elevation: 2.0,
      //                     shadowColor: Colors.black,
      //                     margin: EdgeInsets.symmetric(
      //                       vertical: 10.0,
      //                       horizontal: 25.0,
      //                     ),
      //                     child: Padding(
      //                       padding: EdgeInsets.all(5.0),
      //                       child: ListTile(
      //                         leading: Icon(
      //                           Icons.phone,
      //                           color: Color(0xffFC2244),
      //                         ),
      //                         title: Text(
      //                           '+20 112 597 4848',
      //                           style: TextStyle(
      //                             color: Color(0xffFC2244),
      //                             fontFamily: 'SourceCodePro',
      //                             fontSize: 15.0,
      //                             fontWeight: FontWeight.w600,
      //                           ),
      //                         ),
      //                       ),
      //                     ),
      //                   ),
      //
      //                   Card(
      //                     elevation: 2.0,
      //                     shadowColor: Colors.black,
      //                     margin: EdgeInsets.symmetric(
      //                       vertical: 10.0,
      //                       horizontal: 25.0,
      //                     ),
      //                     child: Padding(
      //                       padding: const EdgeInsets.all(5.0),
      //                       child: ListTile(
      //                         leading: FaIcon(
      //                           FontAwesomeIcons.linkedin,
      //                           color: Color(0xFF0077B5),
      //                         ),
      //                         title: Text(
      //                           'Enjy Abdelghany',
      //                           style: TextStyle(
      //                             color: Color(0xffFC2244),
      //                             fontFamily: 'SourceCodePro',
      //                             fontSize: 15.0,
      //                             fontWeight: FontWeight.bold,
      //                           ),
      //                         ),
      //                         onTap:
      //                             () => _launchUrl(
      //                               'https://www.linkedin.com/in/enjyabdelghany/',
      //                             ),
      //                       ),
      //                     ),
      //                   ),
      //                   Card(
      //                     shape: RoundedRectangleBorder(
      //                       borderRadius: BorderRadius.circular(15), // زوايا ناعمة
      //                     ),
      //                     elevation: 2.0,
      //                     shadowColor: Colors.black26,
      //                     margin: EdgeInsets.symmetric(
      //                       vertical: 10.0,
      //                       horizontal: 25.0,
      //                     ),
      //
      //                     child: Container(
      //                       decoration: BoxDecoration(
      //                         borderRadius: BorderRadius.circular(15),
      //                         gradient: LinearGradient(
      //                           colors: [Colors.white, Colors.grey.shade100], // خلفية أنعم
      //                           begin: Alignment.topLeft,
      //                           end: Alignment.bottomRight,
      //                         ),
      //                       ),
      //                     // child: Padding(
      //                     //   padding: const EdgeInsets.all(5.0),
      //                       child: ListTile(
      //                         // contentPadding: const EdgeInsets.symmetric(
      //                         //   vertical: 10.0,
      //                         //   horizontal: 15.0,
      //                         // ),
      //                         leading: FaIcon(
      //                           FontAwesomeIcons.github,
      //                           color: Color(0xffFC2244),
      //                           size: 22,
      //                         ),
      //                         title: Text(
      //                           'enjyabdelghany',
      //                           style: TextStyle(
      //                             color: Colors.black,
      //                             fontFamily: 'SourceCodePro',
      //                             fontSize: 15.0,
      //                             fontWeight: FontWeight.bold,
      //                           ),
      //                         ),
      //                         onTap:
      //                             () => _launchUrl(
      //                               'https://github.com/enjyabdelghany',
      //                             ),
      //                       ),
      //                     ),
      //                   ),
      //                 ],
      //               ),
      //             ),
      //           ),
      //         ),
      //       ],
      //     ),
      //   ),
      // );

        initialRoute: Id.id,
        routes: {
          Id.id: (context) => Id(),
          GreenCartInfoScreen.id: (context) =>GreenCartInfoScreen(),
        }
    );
  }
}
