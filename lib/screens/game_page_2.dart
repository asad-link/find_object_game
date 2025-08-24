import 'dart:math';

import 'package:animated_flip_widget/animated_flip_widget.dart';
import 'package:flutter/material.dart';

class CardGameScreen extends StatefulWidget {
  const CardGameScreen({super.key});

  @override
  State<CardGameScreen> createState() => _CardGameScreenState();
}

class _CardGameScreenState extends State<CardGameScreen> {

  List<FlipController> flipControllers = List.generate(3, (_) => FlipController());
  List<bool> isFlipped = List.generate(3, (_) => false);
  List<Offset> positions = [Offset(20, 100), Offset(140, 100), Offset(260, 100)];
  int objectCard = 0;
  List<int> cardOrder = [0, 1, 2];
  bool isShuffling = false;
  @override
  void initState() {
    super.initState();
    objectCard = Random().nextInt(3);
  }
  void shuffleCards() async {
    if (isShuffling) return;
    setState(() => isShuffling = true);
    for (int i = 0; i < 3; i++) {
      if (isFlipped[i]) {
        flipControllers[i].flip();
        isFlipped[i] = false;
      }
    }
    await Future.delayed(Duration(milliseconds: 500));
    const int shuffleCount = 5;
    for (int i = 0; i < shuffleCount; i++) {
      setState(() {
        cardOrder.shuffle();
      });
      await Future.delayed(Duration(milliseconds: 500));
    }
    setState(() => isShuffling = false);
  }
  Offset getPosition(int cardId) {return positions[cardOrder.indexOf(cardId)];}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Card Shuffle Game")),
      body: Stack(
        children: List.generate(3, (index) {
          return AnimatedPositioned(
            duration: Duration(milliseconds: 500),
            left: getPosition(index).dx,
            top: getPosition(index).dy,
            child: GestureDetector(
              onTap: () {
                if (!isFlipped[index] && !isShuffling) {
                  flipControllers[index].flip();
                  isFlipped[index] = true;
                  bool isCorrect = cardOrder[index] == objectCard;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(isCorrect ? '🎉 Correct!' : '❌ Wrong'),
                      backgroundColor: isCorrect ? Colors.green : Colors.red,
                      duration: Duration(seconds: 1),
                    ),
                  );
                }
              },
              child: SizedBox(
                width: 100, height: 150,
                child: AnimatedFlipWidget(
                  front: Card(child: Center(child: Text("?"))),
                  back: Card(
                    color: cardOrder[index] == objectCard ? Colors.green : Colors.red,
                    child: Center(
                      child: cardOrder[index] == objectCard ? Icon(Icons.star, color: Colors.white, size: 40)
                          : Icon(Icons.close, color: Colors.white, size: 40),
                    ),
                  ),
                  controller: flipControllers[index],
                  flipDirection: FlipDirection.vertical,
                  clickable: false,
                  flipDuration: Duration(milliseconds: 300),
                ),
              ),
            ),
          );
        }),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: shuffleCards,
        child: Icon(Icons.shuffle),
      ),
    );
  }
}
