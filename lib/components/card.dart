import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mi_card/components/constant.dart';


class card extends StatelessWidget {
  IconData icon;
  String title;
  String? url;
  VoidCallback onTap;

  card({required this.icon, required this.title, required this.onTap});


  @override
  Widget build(BuildContext context) {
    return Card(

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
        padding: EdgeInsets.symmetric(
          vertical: 10.0,
          horizontal: 15.0,
        ),

        child: ListTile(
          leading: FaIcon(
            icon,
            color: Kred,
            size: 25,
          ),
          title: Text(
            title,
            style: TextStyle(
              color: Colors.black,
              fontFamily: 'SourceCodePro',
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          onTap:
              onTap,
          ),
        ),
      );
  }
}
