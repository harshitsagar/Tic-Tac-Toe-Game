import 'package:flutter/material.dart';

class ScoreBoard extends StatelessWidget {
  final int xWins;
  final int draws;
  final int oWins;

  const ScoreBoard({
    super.key,
    required this.xWins,
    required this.draws,
    required this.oWins,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildScoreItem('X Wins', xWins, Colors.blue),
        _buildScoreItem('Draws', draws, Colors.grey),
        _buildScoreItem('O Wins', oWins, Colors.red),
      ],
    );
  }

  Widget _buildScoreItem(String title, int score, Color color) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 5),
        Text(
          '$score',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color),
        ),
      ],
    );
  }
}