import 'package:flutter/material.dart';

class FlashcardMeaningTile extends StatelessWidget {
  final String label;
  final String text;
  final List<String> listTexts;

  const FlashcardMeaningTile({super.key, required this.label, this.text = '', this.listTexts = const []});

  @override
  Widget build(BuildContext context) {
    if (label.isEmpty || (text.isEmpty && listTexts.isEmpty)) return Container();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 15),
        ),
        if (text.isNotEmpty)
          Text(
            text,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w400, fontSize: 16),
          )
        else
          ListView.builder(
            itemBuilder: (_, index) {
              return Text(
                '${index + 1}. ${listTexts[index]}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w400, fontSize: 16),
              );
            },
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: listTexts.length,
          ),

        SizedBox(height: 12),
      ],
    );
  }
}
