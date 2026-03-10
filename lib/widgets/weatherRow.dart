import 'package:flutter/material.dart';

Widget weatherRow(String day, String iconUrl, String min, String max) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(flex: 3,child: Text(day, style: const TextStyle(fontSize: 16))),
        Expanded(flex: 4,child: Image.network("https:$iconUrl", height: 28,)),
        Expanded(flex: 2,
          child: Text("$min\u00B0   $max\u00B0",
              style: const TextStyle(fontSize: 16)),
        ),
      ],
    ),
  );
}