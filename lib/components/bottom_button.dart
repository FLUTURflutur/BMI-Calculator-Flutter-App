import 'package:flutter/material.dart';
import 'constants.dart';


class BottomButton extends StatelessWidget {
  const BottomButton({required this.text, required this.onTap});

  final String text;
  final Function onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap as void Function()?,
      child: Container(
        alignment: Alignment.center,
        child: Text("$text",
          style: TextStyle(
              fontSize: 25.0,
              fontWeight: FontWeight.bold,
              color: kInactiveCardColor),
        ),
        color: kBottomContainerColor,
        width: double.infinity,
        margin: EdgeInsets.only(top: 10.0),
        padding: EdgeInsets.only(bottom: 10.0),
        height: kBottomContainerHeight,
      ),);
  }
}
