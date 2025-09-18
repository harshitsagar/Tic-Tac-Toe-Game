import 'package:flutter/material.dart';

class StatusMessage extends StatelessWidget {
  final String winner;
  final bool isDraw;

  const StatusMessage({
    super.key,
    required this.winner,
    required this.isDraw,
  });

  @override
  Widget build(BuildContext context) {
    if (winner.isNotEmpty) {
      return Text(
        'Player $winner wins!',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: winner == 'X' ? Colors.blue : Colors.red,
        ),
      );
    } else if (isDraw) {
      return const Text(
        "It's a draw!",
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      );
    } else {
      return const SizedBox.shrink();
    }
  }
}