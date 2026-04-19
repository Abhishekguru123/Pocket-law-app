import 'package:flutter/material.dart';

class ExampleBlock extends StatelessWidget {
  final String examples; // contains \n between items
  const ExampleBlock({super.key, required this.examples});

  @override
  Widget build(BuildContext context) {
    final lines = examples
        .split('\n')
        .where((e) => e.trim().isNotEmpty)
        .toList();
    if (lines.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Examples', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        ...lines.map(
          (e) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('•  '),
                Expanded(child: Text(e.trim())),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
