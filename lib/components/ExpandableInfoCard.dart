import 'package:flutter/material.dart';
import 'constant.dart';

class ExpandableInfoCard extends StatefulWidget {
  final String title;
  final String description;

  const ExpandableInfoCard({
    required this.title,
    required this.description,
  }) ;

  @override
  _ExpandableInfoCardState createState() => _ExpandableInfoCardState();
}

class _ExpandableInfoCardState extends State<ExpandableInfoCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 350),
      curve: Curves.easeInOut,

      margin: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      width: MediaQuery.of(context).size.width*0.95,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color:Color(0x54a4af74),
        boxShadow: [ BoxShadow(
          blurRadius: 1,
          offset: Offset(1, 2),
          color: Color(0xff343020).withOpacity(0.2),
        ),],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontFamily: 'InknutAntiqua',
                  color: Color(0xff343020),
                ),
              ),
              IconButton(
                icon: Icon(
                  _expanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                  size: 26,
                  color: Kbrown,
                ),
                onPressed: () {
                  setState(() {
                    _expanded = !_expanded;
                  });
                },
              )
            ],
          ),


          AnimatedCrossFade(
            duration:  Duration(milliseconds: 350),
            firstChild: SizedBox.shrink(),

            secondChild: Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text(
                widget.description,
                style:  TextStyle(
                  fontSize: 14,
                  fontFamily: 'InknutAntiqua',
                  color: Color(0xff6E6445),
                  height: 2,
                ),
              ),
            ),
            crossFadeState:
            _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          ),
        ],
      ),
    );
  }
}
