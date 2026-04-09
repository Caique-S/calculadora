// lib/widgets/display_area.dart
import 'package:flutter/material.dart';

class DisplayArea extends StatelessWidget {
  final String text;

  const DisplayArea({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      alignment: Alignment.bottomRight,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 64,
          fontWeight: FontWeight.w300,
          color: Colors.white,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}