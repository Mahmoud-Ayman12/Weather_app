import 'package:flutter/material.dart';

class BottomappWidget extends StatelessWidget {
  const BottomappWidget({super.key, required this.icons});

  final IconData icons;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Color(0xFF15417d),
        borderRadius: BorderRadius.circular(15),
        border: Border(
          top: BorderSide(
            width: 1,
            color: Color(0xFF031944).withValues(alpha: .5),
          ),
          left: BorderSide(
            width: 1,
            color: Color(0xFF031944).withValues(alpha: .5),
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withValues(alpha: .1),
            offset: Offset(1, 1),
          ),
        ],
      ),
      child: Icon(icons, color: Colors.white),
    );
  }
}
