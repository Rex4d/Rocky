import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(RockyApp());
}

class RockyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rocky',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}

// 🏠 Home Screen
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Rocky"), centerTitle: true),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Choose Mode",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    padding:
                    EdgeInsets.symmetric(horizontal: 40, vertical: 20)),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => GameScreenAI()),
                  );
                },
                child: Text("🤖 Play with AI", style: TextStyle(fontSize: 20)),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    padding:
                    EdgeInsets.symmetric(horizontal: 40, vertical: 20)),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => GameScreenFriend()),
                  );
                },
                child:
                Text("👥 Play with Friend", style: TextStyle(fontSize: 20)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 🎮 Game vs AI (with Best of 3/5)
class GameScreenAI extends StatefulWidget {
  @override
  _GameScreenAIState createState() => _GameScreenAIState();
}

class _GameScreenAIState extends State<GameScreenAI> {
  final List<String> choices = ["Stone", "Paper", "Scissors", "Pencil"];
  String computerChoice = "";
  String result = "";
  Color resultColor = Colors.black;

  int playerScore = 0;
  int computerScore = 0;

  int roundsToWin = 3; // Best of 3 default
  bool matchOver = false;

  void playGame(String userChoice) {
    if (matchOver) return;

    final random = Random();
    computerChoice = choices[random.nextInt(choices.length)];

    if (userChoice == computerChoice) {
      result = "Draw!";
      resultColor = Colors.blue;
    } else if ((userChoice == "Stone" &&
        (computerChoice == "Scissors" || computerChoice == "Pencil")) ||
        (userChoice == "Paper" &&
            (computerChoice == "Stone" || computerChoice == "Pencil")) ||
        (userChoice == "Scissors" &&
            (computerChoice == "Paper" || computerChoice == "Pencil")) ||
        (userChoice == "Pencil" && computerChoice == "Paper")) {
      result = "You Win!";
      resultColor = Colors.green;
      playerScore++;
    } else {
      result = "Computer Wins!";
      resultColor = Colors.red;
      computerScore++;
    }

    checkMatchWinner();
    setState(() {});
  }

  void checkMatchWinner() {
    int requiredWins = (roundsToWin ~/ 2) + 1;

    if (playerScore == requiredWins) {
      result = "🎉 You won the match!";
      resultColor = Colors.green;
      matchOver = true;
    } else if (computerScore == requiredWins) {
      result = "💻 Computer won the match!";
      resultColor = Colors.red;
      matchOver = true;
    }
  }

  void resetMatch() {
    setState(() {
      playerScore = 0;
      computerScore = 0;
      computerChoice = "";
      result = "";
      matchOver = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Rocky - Play with AI")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Match Type: "),
                  DropdownButton<int>(
                    value: roundsToWin,
                    items: [
                      DropdownMenuItem(value: 3, child: Text("Best of 3")),
                      DropdownMenuItem(value: 5, child: Text("Best of 5")),
                    ],
                    onChanged: (value) {
                      setState(() {
                        roundsToWin = value!;
                        resetMatch();
                      });
                    },
                  ),
                ],
              ),
              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(children: [
                    Text("Player",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    Text("$playerScore",
                        style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.green)),
                  ]),
                  Column(children: [
                    Text("Computer",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    Text("$computerScore",
                        style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.red)),
                  ]),
                ],
              ),
              SizedBox(height: 30),

              Text("Computer Choice: $computerChoice",
                  style: TextStyle(fontSize: 20)),
              SizedBox(height: 20),

              Text(result,
                  style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: resultColor)),
              SizedBox(height: 40),

              Wrap(
                spacing: 15,
                runSpacing: 15,
                children: choices.map((choice) {
                  return ElevatedButton(
                    onPressed: () => playGame(choice),
                    child: Text(choice, style: TextStyle(fontSize: 18)),
                  );
                }).toList(),
              ),
              SizedBox(height: 40),
              ElevatedButton(
                onPressed: resetMatch,
                child: Text("🔄 Reset Match"),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// 🎮 Game vs Friend
class GameScreenFriend extends StatefulWidget {
  @override
  _GameScreenFriendState createState() => _GameScreenFriendState();
}

class _GameScreenFriendState extends State<GameScreenFriend> {
  final List<String> choices = ["Stone", "Paper", "Scissors", "Pencil"];
  String player1Choice = "";
  String player2Choice = "";
  String result = "";
  Color resultColor = Colors.black;

  void chooseForPlayer(int player, String choice) {
    setState(() {
      if (player == 1) {
        player1Choice = choice;
      } else {
        player2Choice = choice;
      }

      if (player1Choice.isNotEmpty && player2Choice.isNotEmpty) {
        _calculateResult();
      }
    });
  }

  void _calculateResult() {
    if (player1Choice == player2Choice) {
      result = "Draw!";
      resultColor = Colors.blue;
    } else if ((player1Choice == "Stone" &&
        (player2Choice == "Scissors" || player2Choice == "Pencil")) ||
        (player1Choice == "Paper" &&
            (player2Choice == "Stone" || player2Choice == "Pencil")) ||
        (player1Choice == "Scissors" &&
            (player2Choice == "Paper" || player2Choice == "Pencil")) ||
        (player1Choice == "Pencil" && player2Choice == "Paper")) {
      result = "Player 1 Wins!";
      resultColor = Colors.green;
    } else {
      result = "Player 2 Wins!";
      resultColor = Colors.red;
    }
  }

  void resetGame() {
    setState(() {
      player1Choice = "";
      player2Choice = "";
      result = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Rocky - Play with Friend")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Player 1: $player1Choice",
                  style: TextStyle(fontSize: 20, color: Colors.green)),
              Text("Player 2: $player2Choice",
                  style: TextStyle(fontSize: 20, color: Colors.red)),
              SizedBox(height: 20),

              Text(result,
                  style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: resultColor)),
              SizedBox(height: 30),

              Text("Choose for Player 1",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Wrap(
                spacing: 10,
                children: choices.map((c) {
                  return ElevatedButton(
                      onPressed: () => chooseForPlayer(1, c),
                      child: Text(c));
                }).toList(),
              ),
              SizedBox(height: 20),

              Text("Choose for Player 2",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Wrap(
                spacing: 10,
                children: choices.map((c) {
                  return ElevatedButton(
                      onPressed: () => chooseForPlayer(2, c),
                      child: Text(c));
                }).toList(),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: resetGame,
                child: Text("Reset"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
