import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<int> cardOrder = [0, 1, 2]; // Card indexes
  int objectCard = 1; // Hidden object is on card index 1 (will be shuffled)
  bool isShuffling = false;
  bool showResult = false;

  void shuffleCards() async {
    setState(() {
      isShuffling = true;
      showResult = false;
    });

    await Future.delayed(Duration(seconds: 1));
    cardOrder.shuffle(); // Random shuffle

    setState(() {
      isShuffling = false;
    });
  }

  void flipCard(int index) {
    if (!isShuffling) {
      setState(() {
        showResult = true;
      });
      bool found = cardOrder[index] == objectCard;
      print(found ? "🎉 Found it!" : "❌ Try again!");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Find the Object')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(3, (index) {
              bool isObject = showResult && cardOrder[index] == objectCard;
              return GestureDetector(
                onTap: () => flipCard(index),
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 500),
                  width: 100,
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.blueGrey,
                    borderRadius: BorderRadius.circular(8),
                    image: isObject
                        ? DecorationImage(
                      image: AssetImage("assets/images/minion_hi.png"),
                      fit: BoxFit.cover,
                    )
                        : null,
                  ),
                  child: Center(
                    child: !isObject ? Text("Card") : SizedBox(),
                  ),
                ),
              );
            }),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: shuffleCards,
            child: Text('Shuffle'),
          ),
        ],
      ),
    );
  }
}

