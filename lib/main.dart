import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

// ⌘. on "MyApp" → expects "Convert to ConsumerStatefulWidget"
// Actual: no riverpod_lint assists appear
class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Repro')),
        body: const Center(child: Text('Hello')),
      ),
    );
  }
}