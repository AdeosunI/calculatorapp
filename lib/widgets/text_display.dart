import 'package:flutter/material.dart';

class TextDisplay extends StatelessWidget {
  const TextDisplay({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsetsGeometry.all(10),
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 248, 243, 243),
        border: Border.all(color: Colors.black, width: 1),
      ),
      child: TextField(
        decoration: inputDecoration,
        controller: controller,
        maxLines: 1,
        textAlign: TextAlign.right,
        style: textStyle,
        autofocus: true,
        showCursor: true,
        readOnly: true,
      ),
    );
  }
}

const inputDecoration = InputDecoration(
  border: InputBorder.none,
  focusedBorder: InputBorder.none,
  enabledBorder: InputBorder.none,
  errorBorder: InputBorder.none,
  disabledBorder: InputBorder.none,
  hintText: "0",
);

const textStyle = TextStyle(fontSize: 25);
