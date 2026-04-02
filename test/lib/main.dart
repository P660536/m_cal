import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

void main() {
  runApp(KidCalculator());
}

class KidCalculator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ماشین حساب کوچولو',
      theme: ThemeData(primarySwatch: Colors.pink),
      home: CalculatorHome(),
    );
  }
}

class CalculatorHome extends StatefulWidget {
  @override
  _CalculatorHomeState createState() => _CalculatorHomeState();
}

class _CalculatorHomeState extends State<CalculatorHome> {
  String equation = "0";
  String result = "0";
  String expression = "";

  buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == "C") {
        equation = "0";
        result = "0";
      } else if (buttonText == "⌫") {
        equation = equation.substring(0, equation.length - 1);
        if (equation == "") equation = "0";
      } else if (buttonText == "=") {
        expression = equation;
        expression = expression.replaceAll('×', '*').replaceAll('÷', '/');
        try {
          Parser p = Parser();
          Expression exp = p.parse(expression);
          ContextModel cm = ContextModel();
          result = '${exp.evaluate(EvaluationType.REAL, cm)}';
        } catch (e) {
          result = "خطا!";
        }
      } else {
        if (equation == "0") {
          equation = buttonText;
        } else {
          equation = equation + buttonText;
        }
      }
    });
  }

  Widget buildButton(String buttonText, Color color) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.all(8),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: EdgeInsets.all(24),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            elevation: 5,
          ),
          onPressed: () => buttonPressed(buttonText),
          child: Text(buttonText, style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.white)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue[50],
      appBar: AppBar(title: Text("ماشین حساب رنگی 🌈"), centerTitle: true, backgroundColor: Colors.orangeAccent),
      body: Column(
        children: <Widget>[
          Container(
            alignment: Alignment.centerRight,
            padding: EdgeInsets.symmetric(vertical: 24, horizontal: 12),
            child: Text(equation, style: TextStyle(fontSize: 32, color: Colors.deepPurple)),
          ),
          Container(
            alignment: Alignment.centerRight,
            padding: EdgeInsets.symmetric(vertical: 24, horizontal: 12),
            child: Text(result, style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.pink)),
          ),
          Expanded(child: Divider()),
          Column(children: [
            Row(children: [
              buildButton("C", Colors.redAccent),
              buildButton("⌫", Colors.orange),
              buildButton("÷", Colors.amber),
            ]),
            Row(children: [
              buildButton("7", Colors.blueAccent),
              buildButton("8", Colors.blueAccent),
              buildButton("9", Colors.blueAccent),
              buildButton("×", Colors.amber),
            ]),
            Row(children: [
              buildButton("4", Colors.green),
              buildButton("5", Colors.green),
              buildButton("6", Colors.green),
              buildButton("-", Colors.amber),
            ]),
            Row(children: [
              buildButton("1", Colors.purpleAccent),
              buildButton("2", Colors.purpleAccent),
              buildButton("3", Colors.purpleAccent),
              buildButton("+", Colors.amber),
            ]),
            Row(children: [
              buildButton("0", Colors.blueGrey),
              buildButton(".", Colors.blueGrey),
              buildButton("=", Colors.pinkAccent),
            ]),
          ])
        ],
      ),
    );
  }
}