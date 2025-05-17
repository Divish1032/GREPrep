import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../../../constants/colors.dart';
import '../../../constants/dummy.dart';
import '../../../models/last_session.dart';
import '../../../widgets/custom_button.dart';

/// A card showing “Resume Your Learning” with progress and a Continue button.
class ResumeLearningCard extends StatelessWidget {
  final LastSession session;
  final VoidCallback onResume;

  const ResumeLearningCard({super.key, required this.session, required this.onResume});

  // Function to shuffle, group words, and save to Firestore
  Future<void> createAndSaveWordDecks({int deckSize = 48}) async {
    final random = Random();
    List<String> shuffledWords = List.from(allWords); // Create a mutable copy
    shuffledWords.shuffle(random);

    List<List<String>> decks = [];
    for (int i = 0; i < shuffledWords.length; i += deckSize) {
      int end = (i + deckSize < shuffledWords.length) ? i + deckSize : shuffledWords.length;
      if (i < end) {
        decks.add(shuffledWords.sublist(i, end));
      }
    }

    FirebaseFirestore firestore = FirebaseFirestore.instance;
    final decksCollectionDocument = firestore.collection('config').doc('gre_word_decks');

    Map<String, dynamic> greWordDecksData = {};

    for (int i = 0; i < decks.length; i++) {
      List<String> deck = decks[i];
      List<Map<String, dynamic>> wordsDeck =
          deck.map((a) {
            String wordId = firestore.collection('config').doc('gre_word_decks').collection('words').doc().id;
            return {'id': wordId, 'word': a};
          }).toList();
      final deckDocRef = decksCollectionDocument.collection('decks').doc();

      // Structure the data within the document
      Map<String, dynamic> deckData = {
        'deckId': deckDocRef.id,
        'sequenceOrder': i + 1,
        'deckName': 'GRE SET ${i + 1}',
        'words': wordsDeck,
        'wordCount': deck.length,
        'createdAt': FieldValue.serverTimestamp(),
      };

      greWordDecksData.putIfAbsent(deckData['deckName'], () => deckData);
    }

    // Commit the batch write
    try {
      await decksCollectionDocument.set(greWordDecksData);
      print("Successfully saved ${decks.length} decks to Firestore.");
    } catch (e) {
      print("Error saving decks to Firestore: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = session.currentIndex / session.totalWords;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
            ),
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                Text('🔥 5‑Day Streak', style: context.textTheme.titleMedium?.copyWith(color: AppColors.primaryWhite)),
                Spacer(),
                Text('Know More', style: context.textTheme.titleMedium?.copyWith(color: AppColors.primaryWhite)),
                SizedBox(width: 8),
                Icon(FontAwesomeIcons.arrowRight, color: AppColors.primaryWhite, size: 16),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Resume Your Practice', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(session.deckName, style: Theme.of(context).textTheme.titleLarge),
                    Text(
                      'Last: ${TimeOfDay.fromDateTime(session.lastStudied).format(context)}',
                      style: context.textTheme.labelSmall,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: progress),
                  duration: const Duration(milliseconds: 800),
                  builder: (context, value, _) {
                    return LinearProgressIndicator(value: value);
                  },
                ),
                const SizedBox(height: 4),
                Text(
                  '${session.currentIndex} of ${session.totalWords} words',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: CustomButton(
                    onPressed: () {
                      onResume();
                    },
                    icon: Icon(Icons.play_arrow, color: AppColors.primaryWhite),
                    text: 'Resume',
                    textColor: AppColors.primaryWhite,
                    backgroundColor: Get.isDarkMode ? AppColors.bgDarkSecondary : AppColors.accent,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
