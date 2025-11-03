import 'package:flutter/material.dart';
import 'home.dart';
import 'result_screen.dart';

void main(){
  return runApp(BmiCalculator());
}

class BmiCalculator extends StatelessWidget {
  const BmiCalculator({super.key});

  get bmi => null;


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        'homepage': (context){ return const HomePage();},
       'resultpage': (context)=>  ResultPage(bmi: bmi, category: '',),
      },
        home: HomePage(),
    );
  }
}
