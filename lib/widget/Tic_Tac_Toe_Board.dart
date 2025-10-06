
import 'package:flutter/material.dart';

class TicTacToeBoard extends StatefulWidget {
  const TicTacToeBoard({super.key, required this.onWin});
  final Function(String) onWin;
  @override
  State<TicTacToeBoard> createState() => _TicTacToeBoardState();
}

class _TicTacToeBoardState extends State<TicTacToeBoard> {
  List<String> board = List.filled(9, '');
  String currentplayer = 'X';
  String winner = '';
  int xScore = 0;
  int oScore = 0;

  final List<List<int>> winpatterns = [
    [0, 1, 2],
    [3, 4, 5],
    [6, 7, 8],
    [0, 3, 6],
    [1, 4, 7],
    [2, 5, 8],
    [0, 4, 8],
    [2, 4, 6],
  ];
  void makemove(int index) {

  if (board[index] != '' || winner != '') return;

  board[index] = currentplayer;

  cheakWinner();

 
  if (winner == '' && !board.contains('')) {
    winner = 'Draw';
    showWinnerDialog('Draw'); 
  }


  if (winner == '') {
    currentplayer = currentplayer == 'X' ? 'O' : 'X';
  }

  setState(() {});
}


  void resetGame() {
    setState(() {
      board = List.filled(9, '');
      winner = '';
      currentplayer = 'X';
    });
  }
  
void showWinnerDialog(String winner) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.deepPurple[900],
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              winner == 'Draw' ? Icons.sentiment_neutral : Icons.emoji_events,
              color: winner == 'Draw'
                  ? Colors.yellow
                  : winner == 'X'
                      ? Colors.blue
                      : Colors.red,
              size: 70,
            ),
            const SizedBox(height: 15),
            Text(
              winner == 'Draw' ? "Game Draw!" : "Winner: $winner",
              style: TextStyle(
                color: winner == 'Draw'
                    ? Colors.yellow
                    : winner == 'X'
                        ? Colors.blue
                        : Colors.red,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                shadows: const [
                  Shadow(
                      color: Colors.black54,
                      blurRadius: 10,
                      offset: Offset(2, 2))
                ],
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: winner == 'X'
                    ? Colors.blue
                    : winner == 'O'
                        ? Colors.red
                        : Colors.grey[700],
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () {
                Navigator.pop(context);
                resetGame();
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                child: Text(
                  "Reset Game",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

 
  void cheakWinner() {
    for (var Pattern in winpatterns) {
      String a = board[Pattern[0]];
      String b = board[Pattern[1]];
      String c = board[Pattern[2]];

      if (a != '' && a == b && b == c) {
        setState(() {
          winner = a;
        });
        showWinnerDialog(winner);
        widget.onWin(winner); // parent কে winner পাঠানো
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final Size = MediaQuery.of(context).size;
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: Size.height * 0.7),
      child: GridView.builder(
        itemCount: 9,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
        ),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => makemove(index),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white24),
              ),
              child: Center(
                child: Text(
                  board[index],
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 97,
                    shadows: [
                      Shadow(
                        blurRadius: 22,
                        color: board[index] == ''
                            ? Colors.black
                            : board[index] == 'X'
                            ? Colors.blue
                            : Colors.red,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
