import 'package:flutter/material.dart';
import 'constants.dart';

class cardChildren extends StatelessWidget {
  final IconData? icon;
  final String? text;
  cardChildren({this.icon, this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          size: kIconSize,
          color: kBottomContainerColor,
        ),
        SizedBox(height: 15.0),
        Text('$text',
            style: TextStyle(
              fontSize: 18.0,
              color: kBottomContainerColor,
            )),
      ],
    );
  }
}