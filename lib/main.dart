import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const TicTacToeApp());
}

class TicTacToeApp extends StatelessWidget {
  const TicTacToeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tic Tac Toe',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}



/*
import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const TicTacToeApp());
}

class TicTacToeApp extends StatelessWidget {
  const TicTacToeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tic Tac Toe',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _controller.forward();

    // Navigate to game screen after 3 seconds
    Timer(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const TicTacToeScreen()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: FadeTransition(
          opacity: _animation,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animated X and O
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ScaleTransition(
                    scale: _animation,
                    child: const Text(
                      'X',
                      style: TextStyle(
                        fontSize: 60,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ScaleTransition(
                    scale: Tween<double>(begin: 0, end: 1).animate(
                      CurvedAnimation(
                        parent: _controller,
                        curve: const Interval(0.5, 1.0),
                      ),
                    ),
                    child: const Text(
                      'O',
                      style: TextStyle(
                        fontSize: 60,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // App title with animation
              SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.5),
                  end: Offset.zero,
                ).animate(_animation),
                child: const Text(
                  'Tic Tac Toe',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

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
                _buildScoreBoard(),
                const SizedBox(height: 20),

                // Current player indicator
                _buildPlayerIndicator(),
                const SizedBox(height: 30),

                // Game board
                _buildGameBoard(),
                const SizedBox(height: 30),

                // Game status message
                _buildStatusMessage(),
                const SizedBox(height: 20),

                // Restart button
                _buildRestartButton(),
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

  Widget _buildScoreBoard() {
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

  Widget _buildPlayerIndicator() {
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

  Widget _buildGameBoard() {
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
      onTap: () => _makeMove(row, col),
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

  Widget _buildStatusMessage() {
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

  Widget _buildRestartButton() {
    return ElevatedButton.icon(
      onPressed: _resetGame,
      icon: const Icon(Icons.refresh),
      label: const Text('Restart Game'),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        textStyle: const TextStyle(fontSize: 18),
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

 */