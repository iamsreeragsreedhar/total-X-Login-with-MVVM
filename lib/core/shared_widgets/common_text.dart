import 'package:flutter/material.dart';

class CommonText extends StatelessWidget {
  final String text;
  final TextStyle tStyle;
  const CommonText({super.key, required this.text, required this.tStyle});

  @override
  Widget build(BuildContext context) {
    return Text(text, style: tStyle);
  }
}
