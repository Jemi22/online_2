import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: QuizHomePage(),
    );
  }
}

class QuizHomePage extends StatefulWidget {
  const QuizHomePage({super.key});

  @override
  State<QuizHomePage> createState() => _QuizHomePageState();
}

class _QuizHomePageState extends State<QuizHomePage> {
  List<String> answers = [
    "hypertext markup language",
    "hypertext modified language",
    "hypertext middle language",
    "hypertext market language"
  ];

  String correctAnswer = "hypertext markup language";
  String? selectedAnswer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Quiz App",
          style: TextStyle(fontSize: 30, color: Colors.red),
        ),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Text(
            "Expand HTML",
            style: TextStyle(fontSize: 30),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 400,
            child: ListView.builder(
              itemCount: answers.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    selectedAnswer = answers[index];

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QuizSecondPage(
                          score: selectedAnswer == correctAnswer ? 10 : 0,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    height: 50,
                    margin: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.black,
                    ),
                    child: Center(
                      child: Text(
                        answers[index],
                        style: const TextStyle(
                            fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class QuizSecondPage extends StatefulWidget {
  final int score;

  const QuizSecondPage({super.key, required this.score});

  @override
  State<QuizSecondPage> createState() => _QuizSecondPageState();
}

class _QuizSecondPageState extends State<QuizSecondPage> {
  List<String> answers = [
    "cascading side sheet",
    "cascading style sheet",
    "cascading simple sheet",
    "cascading single sheet",
  ];

  String correctAnswer = "cascading style sheet";
  String? selectedAnswer;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Quiz App",
            style: TextStyle(fontSize: 30, color: Colors.red),
          ),
          backgroundColor: Colors.black,
          centerTitle: true,
        ),
        body: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              "Expand CSS",
              style: TextStyle(fontSize: 30),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 400,
              child: ListView.builder(
                itemCount: answers.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      selectedAnswer = answers[index];

                      int totalScore = widget.score +
                          (selectedAnswer == correctAnswer ? 10 : 0);

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ResultPage(score: totalScore),
                        ),
                      );
                    },
                    child: Container(
                      height: 50,
                      margin: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.black,
                      ),
                      child: Center(
                        child: Text(
                          answers[index],
                          style: const TextStyle(
                              fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultPage extends StatelessWidget {
  final int score;

  const ResultPage({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Result",
            style: TextStyle(fontSize: 30, color: Colors.red),
          ),
          backgroundColor: Colors.black,
          centerTitle: true,
        ),
        body: Center(
          child: Text(
            "Your Score: $score",
            style: const TextStyle(fontSize: 30),
          ),
        ),
      ),
    );
  }
}

    
      