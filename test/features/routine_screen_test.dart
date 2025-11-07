import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:neurobuddy/core/models/routine.dart';
import 'package:neurobuddy/features/routine_coach/application/routine_controller.dart';
import 'package:neurobuddy/features/routine_coach/presentation/routine_screen.dart';

void main() {
  RoutineState buildState(int index, {String captions = 'Ready'}) {
    return RoutineState(
      routine: brushTeethRoutine,
      currentStepIndex: index,
      captions: captions,
      isListening: index.isEven,
    );
  }

  testWidgets('renders routine title and captions', (tester) async {
    final state = buildState(0, captions: 'Let us begin');

    await tester.pumpWidget(
      MaterialApp(
        home: RoutineCoachView(state: state, onMicTap: () {}, onRepeat: () {}),
      ),
    );

    expect(find.text('Brush Teeth'), findsOneWidget);
    expect(find.text('Let us begin'), findsOneWidget);
  });

  testWidgets('updates progress indicator when state changes', (tester) async {
    final stateOne = buildState(0);
    final stateTwo = buildState(3);

    await tester.pumpWidget(
      MaterialApp(
        home: RoutineCoachView(
          state: stateOne,
          onMicTap: () {},
          onRepeat: () {},
        ),
      ),
    );

    final firstActiveColor = _dotColor(tester, 0);
    expect(firstActiveColor, Colors.blueAccent);

    await tester.pumpWidget(
      MaterialApp(
        home: RoutineCoachView(
          state: stateTwo,
          onMicTap: () {},
          onRepeat: () {},
        ),
      ),
    );

    final laterColor = _dotColor(tester, 0);
    expect(laterColor, Colors.green);
  });
}

Color? _dotColor(WidgetTester tester, int index) {
  final finder = find.byKey(ValueKey('progress_dot_$index'));
  final widget = tester.widget<AnimatedContainer>(finder);
  final decoration = widget.decoration as BoxDecoration?;
  return decoration?.color;
}
