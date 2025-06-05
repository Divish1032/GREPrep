import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gre_prep/models/word_model.dart';

class StatusIndicator extends StatelessWidget {
  final String label;
  final List<Word> words;
  final Color dotColor;

  const StatusIndicator({super.key, required this.label, required this.words, required this.dotColor});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (words.isNotEmpty) {
          showModalBottomSheet(
            context: context,
            useSafeArea: true,
            enableDrag: true,
            constraints: BoxConstraints(minHeight: 150),
            showDragHandle: true,
            isScrollControlled: true,
            builder: (context) {
              return DeckWorkList(words: words, heading: label);
            },
          );
        }
      },
      child: Column(
        children: [
          Row(
            children: [
              Container(width: 10, height: 10, decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle)),
              const SizedBox(width: 6),
              Text(
                label,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 15, fontWeight: FontWeight.w400),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '${words.length}',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class DeckWorkList extends StatefulWidget {
  final List<Word> words;
  final String heading;
  const DeckWorkList({super.key, required this.words, required this.heading});

  @override
  State<DeckWorkList> createState() => _DeckWorkListState();
}

class _DeckWorkListState extends State<DeckWorkList> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Text('${widget.heading} Words', style: Theme.of(context).textTheme.headlineSmall),
            SizedBox(height: 12),
            ListView.builder(
              itemCount: widget.words.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (_, index) {
                return Text(
                  '${index + 1}. ${widget.words[index].text}'.capitalize ?? '',
                  style: Theme.of(context).textTheme.bodyLarge,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
