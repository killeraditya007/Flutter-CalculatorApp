import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Calculator());
  }
}

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String _expression = "0";
  String _result = "0";
  bool flag = false;

  String evaluate() {
    try {
      ExpressionParser p = GrammarParser();
      Expression exp = p.parse(_expression);
      ContextModel cm = ContextModel();

      final evaluator = RealEvaluator(cm);
      return evaluator.evaluate(exp).floor().toString();
    } catch (e) {
      return "Error";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: <Widget>[
            // Display Section
            Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Text(
                _expression,
                style: const TextStyle(color: Colors.white, fontSize: 32),
              ),
            ),
            Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                _result,
                style: const TextStyle(color: Colors.white, fontSize: 48),
              ),
            ),
            const SizedBox(height: 10),
            // Buttons Section
            Column(
              children: [
                Row(
                  children: [
                    buildButton("AC", Colors.grey, Colors.black),
                    buildButton("<-", Colors.grey, Colors.black),
                    buildButton("%", Colors.orange, Colors.white),
                    buildButton("/", Colors.orange, Colors.white),
                  ],
                ),
                Row(
                  children: [
                    buildButton("7", Colors.grey.shade900, Colors.white),
                    buildButton("8", Colors.grey.shade900, Colors.white),
                    buildButton("9", Colors.grey.shade900, Colors.white),
                    buildButton("*", Colors.orange, Colors.white),
                  ],
                ),
                Row(
                  children: [
                    buildButton("4", Colors.grey.shade900, Colors.white),
                    buildButton("5", Colors.grey.shade900, Colors.white),
                    buildButton("6", Colors.grey.shade900, Colors.white),
                    buildButton("-", Colors.orange, Colors.white),
                  ],
                ),
                Row(
                  children: [
                    buildButton("1", Colors.grey.shade900, Colors.white),
                    buildButton("2", Colors.grey.shade900, Colors.white),
                    buildButton("3", Colors.grey.shade900, Colors.white),
                    buildButton("+", Colors.orange, Colors.white),
                  ],
                ),
                Row(
                  children: [
                    buildButton("0", Colors.grey.shade900, Colors.white),
                    buildButton("00", Colors.grey.shade900, Colors.white),
                    buildButton(".", Colors.grey.shade900, Colors.white),
                    buildButton("=", Colors.orange, Colors.white),
                  ],
                ),
                SizedBox(height: 10),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildButton(String text, Color color, Color textColor) {
    Icon icon;
    if (text == "<-") {
      icon = Icon(Icons.backspace, color: textColor, size: 30);
    } else if (text == "*") {
      icon = Icon(Icons.close, color: textColor, size: 30);
    } else {
      icon = Icon(Icons.circle, color: textColor, size: 33);
    }
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(25),
          ),
          onPressed: () {
            setState(() {
              if (text == "AC") {
                _expression = "0";
                _result = "0";
                flag = false;
              } else if (text == "=") {
                _result = evaluate();
              } else if (text == "<-") {
                _expression = _expression.substring(0, _expression.length - 1);
                if (_expression.isEmpty) {
                  _expression = "0";
                }
                flag = false;
              } else {
                if (_expression == "0") {
                  _expression = text == "00" ? "0" : text;
                } else {
                  if (_expression == "+" ||
                      _expression == "-" ||
                      _expression == "*" ||
                      _expression == "/" ||
                      _expression == "%") {
                    _expression = text;
                  } else if (text == "+" ||
                      text == "-" ||
                      text == "*" ||
                      text == "/" ||
                      text == "%") {
                    if (!flag) {
                      _expression += text;
                      flag = true;
                    } else if (text[text.length - 1] == "+" ||
                        text[text.length - 1] == "-" ||
                        text[text.length - 1] == "*" ||
                        text[text.length - 1] == "/" ||
                        text[text.length - 1] == "%") {
                      _expression = _expression.substring(
                        0,
                        _expression.length - 1,
                      );
                      _expression += text;
                    }
                  } else {
                    _expression += text;
                    flag = false;
                  }
                }
              }
            });
          },
          child: text == "<-" || text == "*"
              ? icon
              : Text(text, style: TextStyle(fontSize: 24, color: textColor)),
        ),
      ),
    );
  }
}
