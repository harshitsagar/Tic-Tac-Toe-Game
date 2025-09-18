import 'package:flutter/material.dart';
import 'dart:async';
import '../widgets/score_board.dart';
import '../widgets/player_indicator.dart';
import '../widgets/game_board.dart';
import '../widgets/status_message.dart';
import '../widgets/restart_button.dart';

class TicTacToeScreen extends StatefulWidget {
  const TicTacToeScreen({super.key});

  @override
  State<TicTacToeScreen> createState() => _TicTacToeScreenState();
}

class _TicTacToeScreenState extends State<TicTacToeScreen> {
  List<List<String>> board = List.generate(3, (_) => List.filled(3, ''));
  String currentPlayer = 'X';
  String winner = '';
  bool isDraw = false;
  List<List<int>> winningLine = [];
  int xWins = 0;
  int oWins = 0;
  int draws = 0;
  bool showConfetti = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tic Tac Toe'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _resetGame,
            tooltip: 'Restart Game',
          ),
        ],
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Score board
                ScoreBoard(xWins: xWins, draws: draws, oWins: oWins),
                const SizedBox(height: 20),

                // Current player indicator
                PlayerIndicator(currentPlayer: currentPlayer),
                const SizedBox(height: 30),

                // Game board
                GameBoard(
                  board: board,
                  winningLine: winningLine,
                  currentPlayer: currentPlayer,
                  onCellTapped: _makeMove,
                ),
                const SizedBox(height: 30),

                // Game status message
                StatusMessage(winner: winner, isDraw: isDraw),
                const SizedBox(height: 20),

                // Restart button
                RestartButton(onPressed: _resetGame),
              ],
            ),
          ),

          // Confetti animation
          if (showConfetti)
            IgnorePointer(
              child: Container(
                color: Colors.black.withOpacity(0.4),
                child: const Center(
                  child: Icon(
                    Icons.celebration,
                    color: Colors.yellow,
                    size: 150,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _makeMove(int row, int col) {
    if (board[row][col].isNotEmpty || winner.isNotEmpty || isDraw) {
      return;
    }

    setState(() {
      board[row][col] = currentPlayer;

      if (_checkWin(row, col)) {
        winner = currentPlayer;
        if (winner == 'X') {
          xWins++;
        } else {
          oWins++;
        }
        _showWinAnimation();
      } else if (_checkDraw()) {
        isDraw = true;
        draws++;
      } else {
        currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
      }
    });
  }

  bool _checkWin(int row, int col) {
    // Check row
    if (board[row][0] == currentPlayer &&
        board[row][1] == currentPlayer &&
        board[row][2] == currentPlayer) {
      winningLine = [[row, 0], [row, 1], [row, 2]];
      return true;
    }

    // Check column
    if (board[0][col] == currentPlayer &&
        board[1][col] == currentPlayer &&
        board[2][col] == currentPlayer) {
      winningLine = [[0, col], [1, col], [2, col]];
      return true;
    }

    // Check diagonals
    if (row == col) {
      if (board[0][0] == currentPlayer &&
          board[1][1] == currentPlayer &&
          board[2][2] == currentPlayer) {
        winningLine = [[0, 0], [1, 1], [2, 2]];
        return true;
      }
    }

    if (row + col == 2) {
      if (board[0][2] == currentPlayer &&
          board[1][1] == currentPlayer &&
          board[2][0] == currentPlayer) {
        winningLine = [[0, 2], [1, 1], [2, 0]];
        return true;
      }
    }

    return false;
  }

  bool _checkDraw() {
    for (int i = 0; i < 3; i++) {
      for (int j = 0; j < 3; j++) {
        if (board[i][j].isEmpty) {
          return false;
        }
      }
    }
    return true;
  }

  void _resetGame() {
    setState(() {
      board = List.generate(3, (_) => List.filled(3, ''));
      currentPlayer = 'X';
      winner = '';
      isDraw = false;
      winningLine = [];
      showConfetti = false;
    });
  }

  void _showWinAnimation() {
    setState(() {
      showConfetti = true;
    });

    Timer(const Duration(seconds: 2), () {
      setState(() {
        showConfetti = false;
      });
    });
  }
}