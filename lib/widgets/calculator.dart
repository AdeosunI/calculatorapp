import 'package:calculatorapp/widgets/calculator_buttons.dart';
import 'package:flutter/material.dart';
import 'package:calculatorapp/widgets/text_display.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            Container(
              margin: EdgeInsets.only(bottom: 100),
              child: TextDisplay(controller: _controller),
            ),
            Expanded(
              child: CalculatorButtons(
                onClickNumber: (n) => _controller.text += '$n',
                onClickClear: clearText,
                onClickDelete: onClickDelete,
                onClickArithmetic: onClickArithmetic,
                onClickEquals: onClickEquals,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void clearText() => _controller.clear();

  void onClickEquals() {
    String text = _controller.text;

    if (text.isEmpty || RegExp(r'[\*\-/\+]$').hasMatch(text)) return;

    final result = evaluateExpression(text);

    if (result == double.infinity || result.isNaN) {
      clearText();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Undefined'),
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.only(top: 10, left: 10, right: 10),
        ),
      );
      return;
    }

    if (result % 1 == 0) {
      _controller.text = result.toInt().toString();
    } else {
      _controller.text = result.toString();
    }
  }

  void onClickArithmetic(String sign) {
    final text = _controller.text;
    if (text.isEmpty) return;
    final lastChar = text[text.length - 1];
    if (!RegExp(r'[\*\-/\+]').hasMatch(lastChar)) {
      _controller.text += sign;
    }
  }

  void onClickDelete() {
    if (_controller.text.isEmpty) return;
    _controller.text = _controller.text.substring(
      0,
      _controller.text.length - 1,
    );
  }
}

double evaluateExpression(String expression) {
  List<String> tokens = RegExp(
    r'\d+|\+|\-|\*|\/',
  ).allMatches(expression).map((e) => e.group(0)!).toList();

  double result = double.parse(tokens[0]);

  for (int i = 1; i < tokens.length; i += 2) {
    String op = tokens[i];
    double num = double.parse(tokens[i + 1]);
    switch (op) {
      case '+':
        result += num;
        break;
      case '-':
        result -= num;
        break;
      case '*':
        result *= num;
        break;
      case '/':
        result /= num;

        if (result == double.infinity || result.isNaN) {
          return result;
        }

        break;
    }
  }

  return result;
}
