import 'package:calculator/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  static const routeName = "homepage";

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String result = '';
  String op = '';
  String lhs = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.grey,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: Text(
          "Calculator",
          style: TextStyle(color: Colors.white, fontSize: 30),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    result,
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomButton(
                  onClick: onDigitClick,
                  symbol: 'AC',
                  flexNum: 2,
                ),
                CustomButton(
                  onClick: onOperatorClick,
                  symbol: '%',
                  flexNum: 1,
                ),
                CustomButton(
                  onClick: onOperatorClick,
                  color: Colors.orange,
                  symbol: '/',
                  flexNum: 1,
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomButton(
                  onClick: onDigitClick,
                  symbol: '7',
                  flexNum: 1,
                ),
                CustomButton(
                  onClick: onDigitClick,
                  symbol: '8',
                  flexNum: 1,
                ),
                CustomButton(
                  onClick: onDigitClick,
                  symbol: '9',
                  flexNum: 1,
                ),
                CustomButton(
                  onClick: onOperatorClick,
                  color: Colors.orange,
                  symbol: 'X',
                  flexNum: 1,
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomButton(
                  onClick: onDigitClick,
                  symbol: '4',
                  flexNum: 1,
                ),
                CustomButton(
                  onClick: onDigitClick,
                  symbol: '5',
                  flexNum: 1,
                ),
                CustomButton(
                  onClick: onDigitClick,
                  symbol: '6',
                  flexNum: 1,
                ),
                CustomButton(
                  onClick: onOperatorClick,
                  color: Colors.orange,
                  symbol: '-',
                  flexNum: 1,
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomButton(
                  onClick: onDigitClick,
                  symbol: '1',
                  flexNum: 1,
                ),
                CustomButton(
                  onClick: onDigitClick,
                  symbol: '2',
                  flexNum: 1,
                ),
                CustomButton(
                  onClick: onDigitClick,
                  symbol: '3',
                  flexNum: 1,
                ),
                CustomButton(
                  onClick: onOperatorClick,
                  color: Colors.orange,
                  symbol: '+',
                  flexNum: 1,
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              children: [
                CustomButton(
                  onClick: onDigitClick,
                  symbol: '0',
                  flexNum: 2,
                ),
                CustomButton(
                  onClick: onDigitClick,
                  symbol: '.',
                  flexNum: 1,
                ),
                CustomButton(
                  onClick: onDigitClick,
                  symbol: '=',
                  flexNum: 1,
                  color: Colors.orange,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  onDigitClick(String digit) {
    if (digit == '=') {
      if (lhs.isNotEmpty && op.isNotEmpty) {
        result = calculate(lhs, op, result);
        lhs = '';
        op = '';
      }
    } else if (digit == 'AC') {
      result = '';
      lhs = '';
      op = '';
    } else if (digit == '.') {
      if (result.isEmpty) {
        result = '0.';
      } else if (!result.contains('.')) {
        result += '.';
      }
    } else {
      result += digit;
    }
    setState(() {});
  }

  onOperatorClick(String newOp) {
    if (op.isEmpty) {
      lhs = result;
    } else {
      lhs = calculate(lhs, newOp, result);
    }
    op = newOp;
    result = '';
    setState(() {});
  }

  String calculate(String lhs, String op, String rhs) {
    double n1 = double.parse(lhs);
    double n2 = double.parse(rhs);
    if (op == '+') {
      return '${n1 + n2}';
    } else if (op == '-') {
      return '${n1 - n2}';
    } else if (op == '/') {
      return '${n1 / n2}';
    } else if (op == '%') {
      return '${n1 % n2}';
    } else {
      return '${n1 * n2}';
    }
  }
}
