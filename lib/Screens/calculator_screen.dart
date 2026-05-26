import 'package:flutter/material.dart';
import 'dart:async';
import '../widgets/calc_button.dart'; 

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String displayText = "0";
  String historyText = "";
  
  double num1 = 0.0;
  double num2 = 0.0;
  String operand = "";

  String _currentDateTime = "";
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _updateTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer t) => _updateTime());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _updateTime() {
    DateTime now = DateTime.now();
    String formattedTime = 
        "${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year} - ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}";
    setState(() {
      _currentDateTime = formattedTime;
    });
  }

  void buttonPressed(String buttonText) {
    if (buttonText == "C") {
      displayText = "0";
      historyText = "";
      num1 = 0.0;
      num2 = 0.0;
      operand = "";
    } else if (buttonText == "+" || buttonText == "-" || buttonText == "×" || buttonText == "÷") {
      num1 = double.parse(displayText);
      operand = buttonText;
      historyText = "$displayText $operand";
      displayText = "0";
    } else if (buttonText == ".") {
      if (displayText.contains(".")) return;
      displayText = displayText + buttonText;
    } else if (buttonText == "=") {
      num2 = double.parse(displayText);
      historyText = "$historyText $displayText =";

      if (operand == "+") displayText = (num1 + num2).toString();
      if (operand == "-") displayText = (num1 - num2).toString();
      if (operand == "×") displayText = (num1 * num2).toString();
      if (operand == "÷") displayText = num2 != 0 ? (num1 / num2).toString() : "Error";

      if (displayText.endsWith(".0")) {
        displayText = displayText.substring(0, displayText.length - 2);
      }
      operand = "";
    } else {
      if (displayText == "0") {
        displayText = buttonText;
      } else {
        displayText = displayText + buttonText;
      }
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Ra hengmeng', style: TextStyle(color: Colors.black87)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Text(
                _currentDateTime,
                style: const TextStyle(
                  color: Colors.blueGrey,
                  fontSize: 16.0,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          )
        ],
      ),
      body: Column(
        children: <Widget>[
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.fromLTRB(10, 20, 20, 0),
            child: Text(historyText, style: const TextStyle(fontSize: 24.0, color: Colors.grey)),
          ),
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.fromLTRB(10, 10, 20, 20),
            child: Text(displayText, style: const TextStyle(fontSize: 58.0, fontWeight: FontWeight.bold)),
          ),
          const Expanded(child: Divider(height: 1)),
          
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  flex: 3,
                  child: Column(
                    children: [
                      Row(children: [
                        Expanded(child: CalcButton(text: "7", onPressed: () => buttonPressed("7"))),
                        Expanded(child: CalcButton(text: "8", onPressed: () => buttonPressed("8"))),
                        Expanded(child: CalcButton(text: "9", onPressed: () => buttonPressed("9"))),
                      ]),
                      Row(children: [
                        Expanded(child: CalcButton(text: "4", onPressed: () => buttonPressed("4"))),
                        Expanded(child: CalcButton(text: "5", onPressed: () => buttonPressed("5"))),
                        Expanded(child: CalcButton(text: "6", onPressed: () => buttonPressed("6"))),
                      ]),
                      Row(children: [
                        Expanded(child: CalcButton(text: "1", onPressed: () => buttonPressed("1"))),
                        Expanded(child: CalcButton(text: "2", onPressed: () => buttonPressed("2"))),
                        Expanded(child: CalcButton(text: "3", onPressed: () => buttonPressed("3"))),
                      ]),
                      Row(children: [
                        Expanded(child: CalcButton(text: ".", onPressed: () => buttonPressed("."))),
                        Expanded(child: CalcButton(text: "0", onPressed: () => buttonPressed("0"))),
                        Expanded(child: CalcButton(text: "C", textColor: Colors.white, bgColor: Colors.redAccent, onPressed: () => buttonPressed("C"))),
                      ]),
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      CalcButton(text: "÷", textColor: Colors.blue, onPressed: () => buttonPressed("÷")),
                      CalcButton(text: "×", textColor: Colors.blue, onPressed: () => buttonPressed("×")),
                      CalcButton(text: "-", textColor: Colors.blue, onPressed: () => buttonPressed("-")),
                      CalcButton(text: "+", textColor: Colors.blue, onPressed: () => buttonPressed("+")),
                      CalcButton(text: "=", textColor: Colors.white, bgColor: Colors.blue, onPressed: () => buttonPressed("=")),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

