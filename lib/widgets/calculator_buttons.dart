import 'package:flutter/material.dart';

class CalculatorButtons extends StatelessWidget {
  const CalculatorButtons({
    super.key,
    required this.onClickNumber,
    required this.onClickArithmetic,
    required this.onClickClear,
    required this.onClickDelete,
    required this.onClickEquals,
  });

  final void Function(int num) onClickNumber;
  final void Function(String sign) onClickArithmetic;
  final VoidCallback onClickClear;
  final VoidCallback onClickDelete;
  final VoidCallback onClickEquals;

  @override
  Widget build(BuildContext context) {
    List<Widget> rows = [];

    for (var row in [
      [9, 8, 7],
      [6, 5, 4],
      [3, 2, 1, 0],
    ]) {
      rows.add(
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var n in row)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: SizedBox.expand(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(),
                        ),
                        onPressed: () => onClickNumber(n),
                        child: Text(n.toString()),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    }

    rows.add(
      Expanded(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var sign in ['+', '-', '/', '*'])
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: SizedBox.expand(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(),
                      ),
                      onPressed: () => onClickArithmetic(sign),
                      child: Text(sign.toString()),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );

    rows.add(
      Expanded(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: SizedBox.expand(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(),
                    ),
                    onPressed: onClickDelete,
                    child: Text('Delete'),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: SizedBox.expand(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(),
                    ),
                    onPressed: onClickClear,
                    child: Text('Clear'),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: SizedBox.expand(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(),
                    ),
                    onPressed: () => onClickEquals(),
                    child: Text('='),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    return Column(mainAxisAlignment: MainAxisAlignment.start, children: rows);
  }
}
