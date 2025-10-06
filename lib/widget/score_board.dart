import 'package:flutter/material.dart';
import 'package:tic_tac_toe/widget/Tic_Tac_Toe_Board.dart';

class ScoreBoard extends StatefulWidget {
  const ScoreBoard({super.key, required this.xScore, required this.oScore, });
    final int xScore;
  final int oScore;
  @override
  State<ScoreBoard> createState() => _ScoreBoardState();
}

class _ScoreBoardState extends State<ScoreBoard> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 100),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  " Fawzia",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    shadows: [const Shadow(blurRadius: 30, color: Colors.blue)],
                  ),
                ),
                Text(
                  "Anika", // score
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    shadows: [const Shadow(blurRadius: 22, color: Colors.red)],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                " score : ${widget.xScore}",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 23,
                  shadows: [const Shadow(blurRadius: 30, color: Colors.blue)],
                ),
              ),
              Text(
                " Score:${widget.oScore}", // score
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 23,
                  shadows: [const Shadow(blurRadius: 30, color: Colors.red)],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
