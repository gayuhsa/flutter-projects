import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MaterialApp(
    home: Scaffold(
      backgroundColor: Colors.green.shade900,
      appBar: AppBar(
        backgroundColor: Colors.green.shade900,
        title: Text(
          "Dice",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      body: MyApp(),
    ),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int diceNumber1 = 4;
  int diceNumber2 = 6;
  Random rng = Random();

  void refreshDice() {
    setState(() {
      diceNumber1 = rng.nextInt(6) + 1;
      diceNumber2 = rng.nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () {
                    refreshDice();
                  },
                  child: Image(
                    image: AssetImage("images/dice$diceNumber1.png"),
                  ),
                ),
              ),
              Expanded(
                child: TextButton(
                  onPressed: () {
                    refreshDice();
                  },
                  child: Image(
                    image: AssetImage("images/dice$diceNumber2.png"),
                  ),
                ),
              ),
            ],
          ),
          Container(
            margin: EdgeInsets.all(16),
            child: Text(
              "Total: ${diceNumber1 + diceNumber2}",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}