import 'package:flutter/material.dart';

class PlayerIndicator extends StatelessWidget {
  final String currentPlayer;

  const PlayerIndicator({
    super.key,
    required this.currentPlayer,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Current Player: ',
          style: TextStyle(fontSize: 18, color: Colors.grey[700]),
        ),
        Text(
          currentPlayer,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: currentPlayer == 'X' ? Colors.blue : Colors.red,
          ),
        ),
      ],
    );
  }
}