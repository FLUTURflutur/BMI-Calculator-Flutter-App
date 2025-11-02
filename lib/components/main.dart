import 'package:flutter/material.dart';
import '../screens/input_page.dart';

void main() => runApp(BMICalculator());

List<Color> myColorPalette = [
  Color(0xFF45496a), // Example Red
  Color(0xFF7d8bae), // Example Pink
  Color(0xFFe5857b), // Example Purple
  Color(0xFFf1b2b2), // Example Deep Purple
  Color(0xFFe8ccc7), // Example Indigo
  // Add more colors as needed
];

ThemeData myTheme = ThemeData(

  iconTheme: IconThemeData(color: myColorPalette[0]),
  primaryColor: myColorPalette[0],
  scaffoldBackgroundColor: myColorPalette[4],
  appBarTheme: AppBarTheme(
    backgroundColor: myColorPalette[2],
    iconTheme: IconThemeData(color: myColorPalette[0]),
  ),
  buttonTheme: ButtonThemeData(
    buttonColor: myColorPalette[2],
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: myColorPalette[2],
  ),
  focusColor: myColorPalette[0],

);


class BMICalculator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: myTheme,
      debugShowCheckedModeBanner: false,
      home: InputPage(),
    );
  }
}
