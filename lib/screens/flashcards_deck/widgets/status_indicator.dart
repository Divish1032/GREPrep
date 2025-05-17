import 'package:flutter/material.dart';

class StatusIndicator extends StatelessWidget {
  final String label;
  final int count;
  final Color dotColor;

  const StatusIndicator({super.key, required this.label, required this.count, required this.dotColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Container(width: 10, height: 10, decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle)),
            const SizedBox(width: 6),
            Text(
              label,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 16, fontWeight: FontWeight.w400),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          '$count',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 28, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
