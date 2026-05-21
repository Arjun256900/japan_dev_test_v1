import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:japan_dev_test_v1/core.dart';
import 'package:japan_dev_test_v1/main.dart' as app;

Future<void> execute(
  int stepNo,
  String desc,
  WidgetTester tester,
  Future<void> Function() action,
) async {
  print("Step No: $stepNo, $desc");
  await action();
  await tester.pumpAndSettle();
  await Future.delayed(const Duration(seconds: 2));
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  final duration = Duration(seconds: 1);

  testWidgets("Automated test", (WidgetTester tester) async {
    Future videoDelay(int sec) async {
      for (int i = 0; i < sec; i++) {
        await tester.pumpAndSettle();
        await Future.delayed(duration);
        await tester.pumpAndSettle();
      }
    }

    await execute(1, "Launch the app.", tester, () async {
      app.main();
      Core.testMode = true;
    });

    // 1
    await execute(
      2,
      "Select the first knowledge item from the Home Page.",
      tester,
      () async {
        final item = find.byKey(Key("management"));
        await tester.tap(item);
      },
    );

    await execute(
      3,
      "Play the first educational video on the Content Page.",
      tester,
      () async {
        final pause = find.byKey(Key("pause"));
        await tester.tap(pause);
        await tester.pumpAndSettle();
        await Future.delayed(duration);

        final replay = find.byKey(Key("replay"));
        await tester.tap(replay);
        await tester.pumpAndSettle();
        await Future.delayed(duration);

        // please remove this line if you do not want to wait for video to complete
        // await videoDelay(30);

        final next = find.byKey(Key("next"));
        await tester.tap(next);
      },
    );

    await execute(
      4,
      "Complete the quiz on the QuizPage (for the first knowledge item).",
      tester,
      () async {
        final next = find.byKey(Key("next_submit"));
        await tester.tap(next);
        await tester.pumpAndSettle();
        await Future.delayed(duration);

        final q1 = find.byKey(Key("A"));
        await tester.tap(q1);
        await tester.pumpAndSettle();
        await Future.delayed(duration);

        await tester.tap(next);
        await tester.pumpAndSettle();
        await Future.delayed(duration);

        final q2 = find.byKey(Key("A"));
        await tester.tap(q2);
        await tester.pumpAndSettle();
        await Future.delayed(duration);
        await tester.tap(next);
        await tester.pumpAndSettle();
        await Future.delayed(duration);

        final q3 = find.byKey(Key("B"));
        await tester.tap(q3);
        await tester.pumpAndSettle();
        await Future.delayed(duration);
        await tester.tap(next);
        await tester.pumpAndSettle();
        await Future.delayed(duration);

        final q4 = find.byKey(Key("D"));
        await tester.tap(q4);
        await tester.pumpAndSettle();
        await Future.delayed(duration);

        await tester.tap(next);
        await tester.pumpAndSettle();
      },
    );

    await execute(
      5,
      "Review the score and answer summary on the Results Page.",
      tester,
      () async {
        final exit = find.byKey(Key("exit"));
        await tester.tap(exit);
      },
    );

    // 2
    await execute(
      6,
      "Select the second knowledge item from the Home Page.",
      tester,
      () async {
        final item = find.byKey(Key("venue"));
        await tester.tap(item);
      },
    );

    await execute(
      7,
      "Play the second educational video on the Content Page.",
      tester,
      () async {
        final pause = find.byKey(Key("pause"));
        await tester.tap(pause);
        await tester.pumpAndSettle();
        await Future.delayed(duration);

        final replay = find.byKey(Key("replay"));
        await tester.tap(replay);
        await tester.pumpAndSettle();
        await Future.delayed(duration);

        // please remove this line if you do not want to wait for video to complete
        // await videoDelay(30);

        final next = find.byKey(Key("next"));
        await tester.tap(next);
      },
    );

    await execute(
      8,
      "Complete the quiz on the QuizPage (for the first knowledge item).",
      tester,
      () async {
        final next = find.byKey(Key("next_submit"));
        await tester.tap(next);
        await tester.pumpAndSettle();
        await Future.delayed(duration);

        final q1 = find.byKey(Key("D"));
        await tester.tap(q1);
        await tester.pumpAndSettle();
        await Future.delayed(duration);

        await tester.tap(next);
        await tester.pumpAndSettle();
        await Future.delayed(duration);

        final q2 = find.byKey(Key("D"));
        await tester.tap(q2);
        await tester.pumpAndSettle();
        await Future.delayed(duration);
        await tester.tap(next);
        await tester.pumpAndSettle();
        await Future.delayed(duration);

        final q3 = find.byKey(Key("B"));
        await tester.tap(q3);
        await tester.pumpAndSettle();
        await Future.delayed(duration);
        await tester.tap(next);
        await tester.pumpAndSettle();
        await Future.delayed(duration);

        final q4 = find.byKey(Key("C"));
        await tester.tap(q4);
        await tester.pumpAndSettle();
        await Future.delayed(duration);

        await tester.tap(next);
        await tester.pumpAndSettle();
      },
    );

    await execute(
      9,
      "Review the score and answer summary on the Results Page.",
      tester,
      () async {
        final exit = find.byKey(Key("exit"));
        await tester.tap(exit);
      },
    );
  });
}
