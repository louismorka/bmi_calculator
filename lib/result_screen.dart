import 'package:bmi_calculator/main.dart';
import 'package:flutter/material.dart';
import 'home.dart';

class ResultPage extends StatelessWidget {
  final double bmi;
  final String category;

  const ResultPage({
    super.key,
    required this.bmi,
    required this.category,
  });

  @override


  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0XFF0b0e21),
        appBar: AppBar(
          elevation: 2,
          leading:BackButton(color: Colors.white, onPressed: () {Navigator.pop(context);},),
          backgroundColor: Color(0XFF0a0e21),
          title: Text("BMI CALCULATOR", style: TextStyle(color: Colors.white)),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                SizedBox(width: 450),
                SizedBox(height: 20),
                Text(
                  "YOUR RESULT",
                  style: TextStyle(color: Colors.white, fontSize: 50),
                ),
                SizedBox(height: 35),
                Container(
                  height: 490,
                  width: 380,
                  color: Color(0XFF1d2033),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 40),
                      Text(
                        "$category",
                        style: TextStyle(color: Colors.green, fontSize: 25),
                      ),
                      SizedBox(height: 70),
                      Text(
                        bmi.toStringAsFixed(2),
                        style: TextStyle(color: Colors.white, fontSize: 100),
                      ),
                      SizedBox(height: 70),
                      Text(
                        "Completely Normal. Good Job!",
                        style: TextStyle(color: Colors.grey, fontSize: 25),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            TextButton(
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Color(0XFFea1557)),
                padding: WidgetStatePropertyAll(
                  EdgeInsets.symmetric(horizontal: 110, vertical: 20),
                ),
              ),
              onPressed: () {
                Navigator.of(context).push(
                    MaterialPageRoute(
                    builder: (context) => HomePage()));
              },
              child: Text(
                "RECALCULATE",
                style: TextStyle(color: Colors.white, fontSize: 25),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
