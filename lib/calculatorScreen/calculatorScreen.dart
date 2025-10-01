import 'package:flutter/material.dart';
import 'package:start_app/calculatorScreen/clacButton.dart';

class CalculatorScreen extends StatefulWidget {
  static const String routeName = "CalculatorScreen";
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String displayResult = "";
  String lhs = "";
  String rhs = "";
  String op = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculator", style: TextStyle(fontSize: 32)),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.centerLeft,
              color: Colors.white,
              width: double.infinity,
              child: Text(displayResult, style: TextStyle(fontSize: 45)),
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClacButton(label: "7", onClick: onClicked),
                ClacButton(label: "8", onClick: onClicked),
                ClacButton(label: "9", onClick: onClicked),
                ClacButton(label: "x", onClick: onClickedOperator),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClacButton(label: "4", onClick: onClicked),
                ClacButton(label: "5", onClick: onClicked),
                ClacButton(label: "6", onClick: onClicked),
                ClacButton(label: "-", onClick: onClickedOperator),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClacButton(label: "1", onClick: onClicked),
                ClacButton(label: "2", onClick: onClicked),
                ClacButton(label: "3", onClick: onClicked),
                ClacButton(label: "+", onClick: onClickedOperator),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClacButton(label: "Del", onClick: onClicked),
                ClacButton(label: "0", onClick: onClicked),
                ClacButton(label: "/", onClick: onClickedOperator),
                ClacButton(label: "=", onClick: onClickedEqual),
              ],
            ),
          ),
        ],
      ),
    );
  }

  onClicked(String number) {
    if (number == "Del") {
      if (displayResult.isNotEmpty) {
        displayResult = displayResult.substring(0, displayResult.length - 1);
      }
    } else {
      if (op.isEmpty) {
        displayResult = "";
      }
      displayResult += number;
    }
    setState(() {});
  }

  onClickedOperator(String operator) {
    if (lhs.isEmpty) {
      lhs = displayResult;
    } else {
      lhs = clickCalculat(lhs, op, displayResult);
    }
    op = operator;
    displayResult = "";
    setState(() {});
  }

  onClickedEqual(String equal) {
    String finalResult = clickCalculat(lhs, op, displayResult);
    displayResult = finalResult;
    op = "";
    lhs = "";
    setState(() {});
  }

  String clickCalculat(String lhs, String op, String rhs) {
    double LHS = double.tryParse(lhs) ?? 0;
    double RHS = double.tryParse(rhs) ?? 0;

    switch (op) {
      case "+":
        return (LHS + RHS).toString();
      case "-":
        return (LHS - RHS).toString();
      case "x":
        return (LHS * RHS).toString();
      case "/":
        return (RHS != 0) ? (LHS / RHS).toString() : "Error";
      default:
        return "";
    }
  }
}