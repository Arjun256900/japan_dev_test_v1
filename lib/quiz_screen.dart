import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/utils.dart';
import 'package:japan_dev_test_v1/results_screen.dart';
import 'package:xml/xml.dart';

class QuizScreen extends StatefulWidget {
  final String type;
  final IconData icon;
  const QuizScreen({super.key, required this.icon, required this.type});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<Map<String, dynamic>> quizQuestions = []; // stores questions
  bool isLoading = false;
  final controller = PageController(initialPage: 0);
  int score = 0;

  String getPath() {
    switch (widget.type) {
      case "Management":
        return "assets/Knowledge1.xml";
      case "About the Venue":
        return "assets/Knowledge2.xml";
      case "Facilities":
        return "assets/Knowledge4.xml";
      case "Public Art":
        return "assets/Knowledge3.xml";
      case "Dining & Catering":
        return "assets/Knowledge5.xml";
      default:
        return "assets/Management.mp4";
    }
  }

  @override
  void initState() {
    super.initState();
    loadQuiz();
  }

  Future<void> loadQuiz() async {
    setState(() {
      isLoading = true;
    });
    final response = await rootBundle.loadString(getPath());
    final document = XmlDocument.parse(response);
    final root = document.findAllElements("root").first;

    for (var quizElement in root.childElements) {
      final question = quizElement.findElements('Question').first.innerText;
      final answer = quizElement.findElements('Answer').first.innerText;
      final optionsNode = quizElement.findElements('Options').first;
      final List<Map<String, String>> options = [
        {"A": optionsNode.findElements("A").first.innerText},
        {"B": optionsNode.findElements("B").first.innerText},
        {"C": optionsNode.findElements("C").first.innerText},
        {"D": optionsNode.findElements("D").first.innerText},
      ];
      options.shuffle();
      final questionJson = {
        "question": question,
        "answerOption": answer,
        "options": options,
        "answeredOption": null,
      };

      quizQuestions.add(questionJson);
    }
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(widget.icon),
            const SizedBox(width: 20),
            Text(widget.type, style: TextStyle(fontSize: 24)),
          ],
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: .all(20),
          child: isLoading
              ? Center(child: const CircularProgressIndicator())
              : Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: PageView.builder(
                          controller: controller,
                          physics: const NeverScrollableScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            final question = quizQuestions[index];
                            final List<Map<String, String>> allOptions =
                                question['options'];
                            return Column(
                              mainAxisAlignment: .center,
                              children: [
                                Text(
                                  question['question'],
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: .justify,
                                ),
                                const SizedBox(height: 40),
                                ...List.generate(allOptions.length, (index) {
                                  final optionMap = allOptions[index];
                                  return RadioListTile<String>(
                                    key: Key(optionMap.keys.first),
                                    value: optionMap.keys.first,
                                    groupValue: question['answeredOption'],
                                    onChanged: (value) {
                                      question['answeredOption'] = value;
                                      setState(() {});
                                    },
                                    title: Text(optionMap.values.first),
                                  );
                                }),
                                const Spacer(),
                                Row(
                                  children: [
                                    ElevatedButton(
                                      onPressed: () {
                                        controller.previousPage(
                                          duration: const Duration(
                                            milliseconds: 300,
                                          ),
                                          curve: Curves.easeOut,
                                        );
                                      },
                                      child: Text("Back"),
                                    ),
                                    const Spacer(),
                                    ElevatedButton(
                                      key: Key("next_submit"),
                                      onPressed:
                                          index == quizQuestions.length - 1
                                          ? () {
                                              // submit
                                              if (question['answeredOption'] ==
                                                  null) {
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      "Question Unanswered",
                                                    ),
                                                    duration: const Duration(
                                                      milliseconds: 500,
                                                    ),
                                                  ),
                                                );
                                              } else {
                                                if (question['answeredOption'] ==
                                                    question['answerOption']) {
                                                  score += 25;
                                                }
                                                Get.offAll(
                                                  ResultsScreen(
                                                    score: score,
                                                    quizQuestions:
                                                        quizQuestions,
                                                    icon: widget.icon,
                                                    type: widget.type,
                                                  ),
                                                );
                                              }
                                            }
                                          : () {
                                              // next
                                              if (question['answeredOption'] ==
                                                  null) {
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      "Question Unanswered",
                                                    ),
                                                    duration: const Duration(
                                                      milliseconds: 500,
                                                    ),
                                                  ),
                                                );
                                              } else {
                                                if (question['answeredOption'] ==
                                                    question['answerOption']) {
                                                  score += 25;
                                                }
                                                controller.nextPage(
                                                  duration: const Duration(
                                                    milliseconds: 400,
                                                  ),
                                                  curve: Curves.easeOut,
                                                );
                                              }
                                            },
                                      child: Text(
                                        index == quizQuestions.length - 1
                                            ? "Submit"
                                            : "Next",
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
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
