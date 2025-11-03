import 'package:bmi_calculator/main.dart';
import 'package:bmi_calculator/result_screen.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _BmiCalculatorState();
}

class Result extends _BmiCalculatorState {
  ResultPage(bmi) {
    return bmi;
  }
}

class _BmiCalculatorState extends State<HomePage> {
  bool isMaleSelected = false;
  bool isFemaleSelected = false;
  int weight = 0;
  int age = 0;
  String height = "0";
  String category = "?";
  double bmi = 0;


  @override
  Widget build(buildContext) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0XFF0b0e21),
        appBar: AppBar(
          elevation: 1,
          backgroundColor: Color(0XFF0b0e21),
          centerTitle: true,
          title: Text(
            "BMI CALCULATOR",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
        body: Column(
          children: [
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isMaleSelected = !isMaleSelected;
                      if (isMaleSelected) {
                        isFemaleSelected = false;
                      }
                    });
                    print("male");
                  },
                  child: Container(
                    color: isMaleSelected ? Colors.white24 : Color(0XFF121327),
                    width: 170 - 5,
                    height: 150,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(Icons.male, size: 90, color: Colors.white),
                        Text(
                          'MALE',
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 10.0),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isFemaleSelected = !isFemaleSelected;
                      if (isFemaleSelected) {
                        isMaleSelected = false;
                      }
                    });
                    print("female");
                  },
                  child: Container(
                    color:
                        isFemaleSelected ? Colors.white24 : Color(0XFF121327),
                    width: 170 - 5,
                    height: 150,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(Icons.female, size: 90, color: Colors.white),
                        Text(
                          'FEMALE',
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ), //user gender
            SizedBox(height: 10.0), //spacer
            Container(
              width: 370 - 30,
              height: 180,
              color: Color(0XFF121327),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(vertical: 10),
                  ),
                  Text(
                    "HEIGHT",
                    style: TextStyle(color: Color(0XFF7c7e8d), fontSize: 20),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "$height".toString(),
                            style: TextStyle(color: Colors.white, fontSize: 40),
                          ),
                          Text(
                            'CM',
                            style: TextStyle(
                              fontSize: 20,
                              color: Color(0XFF7c7e8d),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Slider(
                            value: double.parse(height),
                            inactiveColor: Colors.white24,
                            activeColor: Colors.white,
                            min: 0.0,
                            max: 272,
                            thumbColor: Color(0XFFea1557),
                            onChanged: (value) {
                              setState(() {
                                height = value.toStringAsFixed(1);
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 10.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 180,
                  width: 165,
                  color: Color(0XFF121327),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(
                              vertical: 10,
                            ),
                          ),
                          Text(
                            "WEIGHT",
                            style: TextStyle(
                              color: Color(0XFF7c7e8d),
                              fontSize: 20,
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                "$weight",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 40,
                                ),
                              ),
                              Text(
                                'KG',
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Color(0XFF7c7e8d),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    weight--;
                                  });
                                },
                                icon: Icon(
                                  Icons.remove_rounded,
                                  color: Colors.white,
                                  size: 30,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    weight++;
                                  });
                                },
                                icon: Icon(
                                  Icons.add,
                                  color: Colors.white,
                                  size: 30,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 10.0),
                Container(
                  height: 180,
                  width: 170 - 10,
                  color: Color(0XFF121327),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(
                              vertical: 10,
                            ),
                          ),
                          Text(
                            "AGE",
                            style: TextStyle(
                              color: Color(0XFF7c7e8d),
                              fontSize: 20,
                            ),
                          ),
                          Text(
                            "$age",
                            style: TextStyle(color: Colors.white, fontSize: 40),
                          ),
                          Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    age--;
                                  });
                                },
                                icon: Icon(
                                  Icons.remove_rounded,
                                  color: Colors.white,
                                  size: 30,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    age++;
                                  });
                                },
                                icon: Icon(
                                  Icons.add,
                                  color: Colors.white,
                                  size: 30,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ), //weight and age button
            SizedBox(height: 10),

            Column(
              children: [
                TextButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Color(0XFFea1557)),
                    padding: WidgetStatePropertyAll(
                      EdgeInsets.symmetric(horizontal: 100, vertical: 15),
                    ),
                  ),
                  onPressed: () {
                    double heightInMeters = double.parse(height) / 100;
                    if (heightInMeters > 0 && weight > 0) {
                      bmi = weight / (heightInMeters * heightInMeters);
                      print('your bmi is $bmi');
                      if (bmi < 18.5) {
                        category = "Underweight";
                      }
                      if (bmi >= 18.5 && bmi < 24.9) {
                        category = "Normal";
                      }
                      if (bmi >= 25.0 && bmi < 29.9) {
                        category = "Overweight";
                      }
                      if (bmi > 30.0) {
                        category = "Obese";
                      }
                      print("your bmi is $bmi $category");
                    }
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => ResultPage(
                          bmi: bmi,
                          category: category,
                        ),
                      ),
                    );

                  },
                  child: Text(
                    "CALCULATE",
                    style: TextStyle(color: Colors.white, fontSize: 25),
                  ),
                ),
              ],
            ), // calculate button
          ],
        ),
      ),
    );
  }
}
