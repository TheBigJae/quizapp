import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const TechTriviaApp());
}

class TechTriviaApp extends StatelessWidget {
  const TechTriviaApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tech Trivia Quiz',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        useMaterial3: true,
      ),
      home: const QuizScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Question {
  final int id;
  final String question;
  final List<String> options;
  final int correctAnswer;

  Question({
    required this.id,
    required this.question,
    required this.options,
    required this.correctAnswer,
  });
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({Key? key}) : super(key: key);

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final List<Question> questions = [
    Question(
      id: 1,
      question: "What does HTML stand for?",
      options: [
        "Hyper Text Markup Language",
        "High Tech Modern Language",
        "Home Tool Markup Language",
        "Hyperlinks and Text Markup Language"
      ],
      correctAnswer: 0,
    ),
    Question(
      id: 2,
      question: "Which company developed the React JavaScript library?",
      options: ["Google", "Microsoft", "Facebook", "Apple"],
      correctAnswer: 2,
    ),
    Question(
      id: 3,
      question: "What year was Python first released?",
      options: ["1989", "1991", "1995", "2000"],
      correctAnswer: 1,
    ),
    Question(
      id: 4,
      question: "What does CSS stand for?",
      options: [
        "Computer Style Sheets",
        "Cascading Style Sheets",
        "Creative Style System",
        "Colorful Style Sheets"
      ],
      correctAnswer: 1,
    ),
    Question(
      id: 5,
      question: "Which programming language is known as the 'language of the web'?",
      options: ["Python", "Java", "JavaScript", "C++"],
      correctAnswer: 2,
    ),
    Question(
      id: 6,
      question: "What does API stand for?",
      options: [
        "Application Programming Interface",
        "Advanced Programming Integration",
        "Automated Program Interaction",
        "Application Process Integration"
      ],
      correctAnswer: 0,
    ),
    Question(
      id: 7,
      question: "Who is known as the father of computer science?",
      options: ["Bill Gates", "Steve Jobs", "Alan Turing", "Tim Berners-Lee"],
      correctAnswer: 2,
    ),
    Question(
      id: 8,
      question: "What does SQL stand for?",
      options: [
        "Structured Query Language",
        "Simple Question Language",
        "System Quality Language",
        "Sequential Query Logic"
      ],
      correctAnswer: 0,
    ),
    Question(
      id: 9,
      question: "Which version control system was created by Linus Torvalds?",
      options: ["SVN", "Git", "Mercurial", "CVS"],
      correctAnswer: 1,
    ),
    Question(
      id: 10,
      question: "What does IDE stand for in software development?",
      options: [
        "Internet Development Environment",
        "Integrated Development Environment",
        "Interactive Design Editor",
        "Internal Database Engine"
      ],
      correctAnswer: 1,
    ),
  ];

  int currentQuestion = 0;
  Map<int, int> userAnswers = {};
  bool showResults = false;
  int timeLeft = 30;
  Timer? timer;
  int? selectedOption;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void startTimer() {
    timer?.cancel();
    timeLeft = 30;
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (timeLeft > 0) {
          timeLeft--;
        } else {
          handleTimeUp();
        }
      });
    });
  }

  void handleTimeUp() {
    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedOption = userAnswers[currentQuestion];
        startTimer();
      });
    } else {
      setState(() {
        showResults = true;
        timer?.cancel();
      });
    }
  }

  void handleAnswerSelect(int optionIndex) {
    setState(() {
      selectedOption = optionIndex;
      userAnswers[currentQuestion] = optionIndex;
    });
  }

  void handleNext() {
    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedOption = userAnswers[currentQuestion];
        startTimer();
      });
    } else {
      setState(() {
        showResults = true;
        timer?.cancel();
      });
    }
  }

  void handlePrevious() {
    if (currentQuestion > 0) {
      setState(() {
        currentQuestion--;
        selectedOption = userAnswers[currentQuestion];
        startTimer();
      });
    }
  }

  int calculateScore() {
    int score = 0;
    questions.asMap().forEach((index, question) {
      if (userAnswers[index] == question.correctAnswer) {
        score++;
      }
    });
    return score;
  }

  void resetQuiz() {
    setState(() {
      currentQuestion = 0;
      userAnswers.clear();
      showResults = false;
      selectedOption = null;
      startTimer();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showResults) {
      return ResultsScreen(
        questions: questions,
        userAnswers: userAnswers,
        score: calculateScore(),
        onRestart: resetQuiz,
      );
    }

    final question = questions[currentQuestion];
    final progress = (currentQuestion + 1) / questions.length;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF9333EA),
              Color(0xFF2563EB),
              Color(0xFF4F46E5),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Tech Trivia Quiz',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1F2937),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: timeLeft <= 10
                                      ? const Color(0xFFFEE2E2)
                                      : const Color(0xFFF3E8FF),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.access_time,
                                      size: 20,
                                      color: timeLeft <= 10
                                          ? const Color(0xFFDC2626)
                                          : const Color(0xFF9333EA),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      '${timeLeft}s',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: timeLeft <= 10
                                            ? const Color(0xFFDC2626)
                                            : const Color(0xFF9333EA),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Question ${currentQuestion + 1} of ${questions.length}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF6B7280),
                                ),
                              ),
                              Text(
                                '${(progress * 100).toStringAsFixed(0)}% Complete',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF6B7280),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: progress,
                              minHeight: 8,
                              backgroundColor: const Color(0xFFE5E7EB),
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                Color(0xFF9333EA),
                              ),
                            ),
                          ),
                          const SizedBox(height: 30),
                          Text(
                            question.question,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1F2937),
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Expanded(
                            child: ListView.builder(
                              itemCount: question.options.length,
                              itemBuilder: (context, index) {
                                final isSelected = selectedOption == index;
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 12.0),
                                  child: InkWell(
                                    onTap: () => handleAnswerSelect(index),
                                    borderRadius: BorderRadius.circular(12),
                                    child: Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? const Color(0xFFF3E8FF)
                                            : Colors.white,
                                        border: Border.all(
                                          color: isSelected
                                              ? const Color(0xFF9333EA)
                                              : const Color(0xFFD1D5DB),
                                          width: 2,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: isSelected
                                            ? [
                                                BoxShadow(
                                                  color: const Color(0xFF9333EA)
                                                      .withOpacity(0.3),
                                                  blurRadius: 8,
                                                  offset: const Offset(0, 4),
                                                ),
                                              ]
                                            : [],
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 24,
                                            height: 24,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: isSelected
                                                    ? const Color(0xFF9333EA)
                                                    : const Color(0xFF9CA3AF),
                                                width: 2,
                                              ),
                                              color: isSelected
                                                  ? const Color(0xFF9333EA)
                                                  : Colors.white,
                                            ),
                                            child: isSelected
                                                ? const Icon(
                                                    Icons.circle,
                                                    size: 12,
                                                    color: Colors.white,
                                                  )
                                                : null,
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Text(
                                              question.options[index],
                                              style: const TextStyle(
                                                fontSize: 16,
                                                color: Color(0xFF1F2937),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton(
                                  onPressed:
                                      currentQuestion == 0 ? null : handlePrevious,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFFE5E7EB),
                                    foregroundColor: const Color(0xFF374151),
                                    disabledBackgroundColor:
                                        const Color(0xFFF3F4F6),
                                    disabledForegroundColor:
                                        const Color(0xFF9CA3AF),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 16),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    elevation: 0,
                                  ),
                                  child: const Text(
                                    'Previous',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: handleNext,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF9333EA),
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 16),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    elevation: 0,
                                  ),
                                  child: Text(
                                    currentQuestion == questions.length - 1
                                        ? 'Finish'
                                        : 'Next',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ],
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
      ),
    );
  }
}

class ResultsScreen extends StatelessWidget {
  final List<Question> questions;
  final Map<int, int> userAnswers;
  final int score;
  final VoidCallback onRestart;

  const ResultsScreen({
    Key? key,
    required this.questions,
    required this.userAnswers,
    required this.score,
    required this.onRestart,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final percentage = (score / questions.length) * 100;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF9333EA),
              Color(0xFF2563EB),
              Color(0xFF4F46E5),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.emoji_events,
                          size: 80,
                          color: Color(0xFFFBBF24),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Quiz Complete!',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '$score/${questions.length}',
                          style: const TextStyle(
                            fontSize: 56,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF9333EA),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'You scored ${percentage.toStringAsFixed(0)}%',
                          style: const TextStyle(
                            fontSize: 20,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Review Your Answers',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      itemCount: questions.length,
                      itemBuilder: (context, index) {
                        final question = questions[index];
                        final userAnswer = userAnswers[index];
                        final isCorrect =
                            userAnswer == question.correctAnswer;
                        final wasAnswered = userAnswer != null;

                        Color backgroundColor;
                        Color borderColor;
                        IconData iconData;
                        Color iconColor;

                        if (!wasAnswered) {
                          backgroundColor = const Color(0xFFF9FAFB);
                          borderColor = const Color(0xFFD1D5DB);
                          iconData = Icons.cancel;
                          iconColor = const Color(0xFF6B7280);
                        } else if (isCorrect) {
                          backgroundColor = const Color(0xFFF0FDF4);
                          borderColor = const Color(0xFF22C55E);
                          iconData = Icons.check_circle;
                          iconColor = const Color(0xFF22C55E);
                        } else {
                          backgroundColor = const Color(0xFFFEF2F2);
                          borderColor = const Color(0xFFEF4444);
                          iconData = Icons.cancel;
                          iconColor = const Color(0xFFEF4444);
                        }

                        return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: backgroundColor,
                            border: Border.all(color: borderColor, width: 2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(iconData, color: iconColor, size: 24),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${index + 1}. ${question.question}',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF1F2937),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    if (!wasAnswered)
                                      const Text(
                                        'Not answered',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Color(0xFF6B7280),
                                        ),
                                      )
                                    else ...[
                                      Text(
                                        'Your answer: ${question.options[userAnswer]}',
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: Color(0xFF6B7280),
                                        ),
                                      ),
                                      if (!isCorrect) ...[
                                        const SizedBox(height: 4),
                                        Text(
                                          'Correct answer: ${question.options[question.correctAnswer]}',
                                          style: const TextStyle(
                                            fontSize: 14,
                                            color: Color(0xFF22C55E),
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: onRestart,
                        icon: const Icon(Icons.refresh),
                        label: const Text(
                          'Restart Quiz',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF9333EA),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}