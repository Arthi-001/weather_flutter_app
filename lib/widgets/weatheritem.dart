import 'package:flutter/material.dart';

class weatherItem extends StatelessWidget {
  final String time;
  final Widget icon;
   final Color textColor;  

  const weatherItem(this.time, this.icon,this.textColor, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,  // 👈 fixed width
      padding: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            time,
            style:  TextStyle(
              color: textColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),  // 👈 space between time & icon
          icon,
        ],
      ),
    );
  }
}         
              
            