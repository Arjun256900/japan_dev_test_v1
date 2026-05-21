import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:japan_dev_test_v1/home_screen.dart';

class ResultsScreen extends StatefulWidget {
  final List<Map<String, dynamic>> quizQuestions;
  final String type;
  final IconData icon;
  final int score;
  const ResultsScreen({
    super.key,
    required this.score,
    required this.quizQuestions,
    required this.icon,
    required this.type,
  });

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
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
          child: Center(
            child: Column(
              mainAxisAlignment: .center,
              crossAxisAlignment: .center,
              children: [
                Text(
                  "Result\n${widget.score.toString()}",
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                DataTable(
                  border: TableBorder.all(),
                  columns: [
                    DataColumn(label: Text("Your Answer")),
                    DataColumn(label: Text('Correct Answer')),
                  ],
                  rows: List.generate(widget.quizQuestions.length, (index) {
                    final question = widget.quizQuestions[index];
                    final String userOption = question['answeredOption'];
                    final String correctOption = question['answerOption'];
                    final isCorrect = userOption == correctOption;
                    return DataRow(
                      cells: [
                        DataCell(
                          Text(
                            userOption,
                            style: TextStyle(
                              color: isCorrect ? Colors.black : Colors.red,
                            ),
                          ),
                        ),
                        DataCell(
                          Text(
                            correctOption,
                            style: TextStyle(color: Colors.blue),
                          ),
                        ),
                      ],
                    );
                  }),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  key: Key("exit"),
                  onPressed: () {
                    Get.offAll(HomeScreen());
                  },
                  child: Text("Exit"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
