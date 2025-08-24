import 'dart:math';

import 'package:animated_flip_widget/animated_flip_widget.dart';
import 'package:flutter/material.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {

  List<FlipController> flipController = List.generate(3, (_)=>FlipController());
  List<Offset> positions = [Offset(20, 100),Offset(140, 100),Offset(260, 100)];
  List<bool> isFlipped = List.generate(3, (_)=>false);
  bool isShuffling = false;

  int objectCard = 0;
  List<int> cardOrder = [0,1,2];

  @override
  void initState() {
    super.initState();
    objectCard = Random().nextInt(3);
  }

  Offset getPositions(int carId){
    return positions[cardOrder.indexOf(carId)];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: List.generate(3, (index){
          return AnimatedPositioned(
            duration: Duration(milliseconds: 500),
            left: getPositions(index).dx,
            top: getPositions(index).dy,
            child: GestureDetector(
              onTap: (){
                if (!isFlipped[index] && !isShuffling) {
                  flipController[index].flip();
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
                height: 150,
                width: 100,
                child: AnimatedFlipWidget(
                    front: Card(child: Center(child: Text('?'),),),
                    back: Card(
                      color: cardOrder[index]==objectCard? Colors.green : Colors.red,
                      child: Center(
                        child: cardOrder[index]==objectCard?Icon(Icons.star,color: Colors.white,size: 40,)
                            :Icon(Icons.close,color: Colors.white,size: 40,),
                      ),
                    ),
                    controller: flipController[index],
                  flipDirection: FlipDirection.vertical,
                  clickable: false,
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
  void shuffleCards ()async{
    if (isShuffling) return;
    setState(() => isShuffling = true);
    for (int i = 0; i < 3; i++) {
      if (isFlipped[i]) {
        flipController[i].flip();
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
}
