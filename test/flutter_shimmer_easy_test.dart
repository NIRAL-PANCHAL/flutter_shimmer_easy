import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

import 'package:flutter_shimmer_easy/flutter_shimmer_easy.dart';

void main() {
  testWidgets('renders child when shimmer is enabled', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ShimmerBox(child: SizedBox(width: 100, height: 20)),
        ),
      ),
    );

    expect(find.byType(ShimmerBox), findsOneWidget);
    expect(find.byType(SizedBox), findsOneWidget);
  });

  testWidgets('returns plain child when shimmer is disabled', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ShimmerBox(
            config: ShimmerConfig(enabled: false),
            child: Text('No shimmer'),
          ),
        ),
      ),
    );

    expect(find.text('No shimmer'), findsOneWidget);
  });

  testWidgets('loaded factory renders provided child', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ShimmerBox.loaded(child: Text('Loaded')),
        ),
      ),
    );

    expect(find.text('Loaded'), findsOneWidget);
  });
}
