import 'package:flutter/material.dart';
import 'package:tic_tac_toe/widget/Tic_Tac_Toe_Board.dart';
import 'package:tic_tac_toe/widget/score_board.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int xScore = 0;
  int oScore = 0;

  // যখন কেউ জিতবে, TicTacToeBoard এই function call করবে
  void updateScore(String winner) {
    setState(() {
      if (winner == "X") {
        xScore++;
      } else if (winner == "O") {
        oScore++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0F0D23),
      body: Column(
        children: [
          ScoreBoard(xScore: xScore, oScore: oScore),
          TicTacToeBoard(
            onWin: (onwin) {
              updateScore(onwin);
            },
          ),
        ],
      ),
    );
  }
}
