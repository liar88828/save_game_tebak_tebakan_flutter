import 'package:flutter/material.dart';
import 'package:game_tebak_1/assets/animals.dart';
import 'package:game_tebak_1/models/animal.dart';
import 'dart:math';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
  late List<Animal> currentAnimals;
  late Animal currentAnimal;
  int score = 0;
  int questionCount = 0;
  final int totalQuestions = 10;
  bool isAnswered = false;
  bool isCorrect = false;
  late AnimationController _bounceController;

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _setupNextQuestion();
  }

  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  void _setupNextQuestion() {
    setState(() {
      isAnswered = false;
      isCorrect = false;
      questionCount++;

      // Shuffle animals and pick 4 options
      currentAnimals = (animals..shuffle()).take(4).toList();

      // Make sure correct answer is in the list
      currentAnimal = animals[Random().nextInt(animals.length)];
      if (!currentAnimals.contains(currentAnimal)) {
        currentAnimals[0] = currentAnimal;
      }

      // Shuffle the options
      currentAnimals.shuffle();
    });
  }

  void _answerQuestion(Animal selected) {
    if (isAnswered) return;

    setState(() {
      isAnswered = true;
      isCorrect = selected == currentAnimal;
      if (isCorrect) {
        score++;
      }
    });

    _bounceController.forward().then((_) {
      _bounceController.reverse();
    });
  }

  void _nextQuestion() {
    if (questionCount < totalQuestions) {
      _setupNextQuestion();
    } else {
      _showGameOver();
    }
  }

  void _showGameOver() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Permainan Selesai! 🎉'),
        content: Text(
          'Skor Anda: $score / $totalQuestions\n\n'
          '${score == totalQuestions
              ? 'Sempurna! Anda adalah master binatang! 🏆'
              : score >= 7
              ? 'Sangat baik! 👏'
              : 'Bagus, coba lagi! 💪'}',
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _resetGame();
            },
            child: const Text('Main Lagi'),
          ),
        ],
      ),
    );
  }

  void _resetGame() {
    setState(() {
      score = 0;
      questionCount = 0;
      _setupNextQuestion();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tebak Suara & Nama Binatang'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.orange.shade100, Colors.yellow.shade100],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Progress bar
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Soal: $questionCount / $totalQuestions',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Skor: $score',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: questionCount / totalQuestions,
                        minHeight: 8,
                        backgroundColor: Colors.grey.shade300,
                        valueColor: AlwaysStoppedAnimation(
                          Colors.orange.shade400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Main content
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        // Sound wave animation
                        ScaleTransition(
                          scale: Tween<double>(begin: 0.8, end: 1.2).animate(
                            CurvedAnimation(
                              parent: _bounceController,
                              curve: Curves.elasticOut,
                            ),
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.orange.withOpacity(0.3),
                                  blurRadius: 10,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                const SizedBox(height: 10),
                                const Text(
                                  '🔊 Dengarkan Suara Ini:',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                Container(
                                  padding: const EdgeInsets.all(15),
                                  decoration: BoxDecoration(
                                    color: Colors.orange.shade50,
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                      color: Colors.orange.shade300,
                                      width: 2,
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        currentAnimal.soundDescription,
                                        style: TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                          fontStyle: FontStyle.italic,
                                          color: Colors.orange.shade700,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        'Binatang apa yang mengeluarkan suara ini?',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.orange.shade600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 10),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Answer options
                        ...currentAnimals.map((animal) {
                          bool selected = animal == currentAnimal;
                          bool isOptionCorrect = selected && isCorrect;
                          bool isOptionWrong = selected && !isCorrect && isAnswered;

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: GestureDetector(
                              onTap: () => _answerQuestion(animal),
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: isOptionCorrect
                                      ? Colors.green.shade400
                                      : isOptionWrong
                                      ? Colors.red.shade400
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    color: isOptionCorrect
                                        ? Colors.green
                                        : isOptionWrong
                                        ? Colors.red
                                        : Colors.grey.shade300,
                                    width: 2,
                                  ),
                                  boxShadow: [
                                    if (isOptionCorrect || isOptionWrong)
                                      BoxShadow(
                                        color: isOptionCorrect
                                            ? Colors.green.withOpacity(0.4)
                                            : Colors.red.withOpacity(0.4),
                                        blurRadius: 8,
                                        spreadRadius: 2,
                                      ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      animal.emoji,
                                      style: const TextStyle(fontSize: 40),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            animal.name,
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: isOptionCorrect
                                                  ? Colors.white
                                                  : isOptionWrong
                                                  ? Colors.white
                                                  : Colors.black,
                                            ),
                                          ),
                                          if (isAnswered && selected)
                                            Text(
                                              isCorrect
                                                  ? '✓ Benar!'
                                                  : '✗ Salah!',
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: isCorrect
                                                    ? Colors.white
                                                    : Colors.white,
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                    if (isAnswered && selected)
                                      Icon(
                                        isCorrect ? Icons.check : Icons.close,
                                        color: Colors.white,
                                        size: 28,
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),

                        const SizedBox(height: 20),

                        // Show fact if answered
                        if (isAnswered)
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Colors.blue.shade300,
                                width: 2,
                              ),
                            ),
                            child: Column(
                              children: [
                                const Text(
                                  '💡 Fakta Menarik:',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  currentAnimal.fact,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.blue.shade700,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),

                        const SizedBox(height: 20),

                        // Next button
                        if (isAnswered)
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: _nextQuestion,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange.shade400,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                              child: Text(
                                questionCount < totalQuestions
                                    ? 'Soal Berikutnya'
                                    : 'Lihat Hasil',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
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
