import 'package:bmi_calculator/components/constants.dart';
import 'package:bmi_calculator/screens/calculator_brain.dart';
import 'package:flutter/material.dart';
import 'package:bmi_calculator/components/bottom_button.dart';
import 'package:bmi_calculator/screens/calculator_brain.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({required this.bmiResults, required this.resultText, required this.interpretation});

  final String? bmiResults;
  final String? resultText;
  final String? interpretation;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Result Page', style: kLabelTextStyle),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Expanded(child:
            Container(
              width: double.infinity,
              color: Color(0xFFe8ccc7),
                padding: EdgeInsets.only(top:15.0),
                child: Text('Your Result:' , style: kLabelTextStyle2,),
            ),),
          ),
          Expanded(
            child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.0),
              color: Color(0xffe39b92),
            ),
            alignment: Alignment.center,
            margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(resultText!.toUpperCase(),
                style: kNormal,),
                Text(bmiResults!,
                  style: kResult,),
                Text(interpretation!,
                  textAlign: TextAlign.center,
                  style: kDescription,),
              ],
            ),
            ),
          ),
          BottomButton(
              text: "RE-CALCULATE",
              onTap: () {
                Navigator.pop(context);
              }),
        ],
      ),
    );
  }
}
