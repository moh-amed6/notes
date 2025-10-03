import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.symbol,
    required this.flexNum,
    this.color = Colors.black,
    required this.onClick,
  });

  final String symbol;
  final int flexNum;
  final Color color;
  final Function onClick;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flexNum,
      child: Container(
        margin: EdgeInsets.all(8),
        child: ElevatedButton(
          onPressed: () => onClick(symbol),
          style: ElevatedButton.styleFrom(
            backgroundColor: getButtonColor(symbol),
            padding: EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(
            symbol,
            style: TextStyle(
              fontSize: 24,
              color: getTextColor(symbol),
            ),
          ),
        ),
      ),
    );
  }

  // Function to determine the background color of buttons
  Color getButtonColor(String symbol) {
    if ("0123456789.".contains(symbol)) {
      return Colors.grey.shade300;
    } else if ("+-X/%=".contains(symbol)) {
      return Colors.orangeAccent;
    } else if (symbol == "AC") {
      return Colors.redAccent;
    }
    return Colors.blueGrey;
  }

  // Function to determine the text color for contrast
  Color getTextColor(String symbol) {
    if ("+-X/%=AC".contains(symbol)) {
      return Colors.white;
    }
    return Colors.black;
  }
}
