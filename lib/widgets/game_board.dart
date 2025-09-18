import 'package:flutter/material.dart';

class GameBoard extends StatelessWidget {
  final List<List<String>> board;
  final List<List<int>> winningLine;
  final String currentPlayer;
  final Function(int, int) onCellTapped;

  const GameBoard({
    super.key,
    required this.board,
    required this.winningLine,
    required this.currentPlayer,
    required this.onCellTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: AspectRatio(
          aspectRatio: 1,
          child: GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
            ),
            itemCount: 9,
            itemBuilder: (context, index) {
              int row = index ~/ 3;
              int col = index % 3;
              return _buildGridCell(row, col);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildGridCell(int row, int col) {
    bool isWinningCell = winningLine.any((line) => line[0] == row && line[1] == col);

    return GestureDetector(
      onTap: () => onCellTapped(row, col),
      child: Container(
        decoration: BoxDecoration(
          color: isWinningCell
              ? (currentPlayer == 'X' ? Colors.blue[100] : Colors.red[100])
              : Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            if (board[row][col].isEmpty)
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                spreadRadius: 1,
                blurRadius: 2,
                offset: const Offset(0, 1),
              ),
          ],
        ),
        child: Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Text(
              board[row][col],
              key: ValueKey<String>(board[row][col] + row.toString() + col.toString()),
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: board[row][col] == 'X' ? Colors.blue : Colors.red,
              ),
            ),
          ),
        ),
      ),
    );
  }
}