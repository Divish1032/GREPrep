import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:get/get.dart';
import 'package:gre_prep/blocs/deck/deck_bloc.dart';
import 'package:gre_prep/constants/colors.dart';
import 'package:gre_prep/screens/flashcards_deck/widgets/flashcard_meaning_tile.dart';

import '../../../blocs/app/app_bloc.dart';
import '../../../models/word_model.dart';

class FlashCardWidget extends StatefulWidget {
  final bool showMeaning;
  final bool showHint;

  const FlashCardWidget({super.key, required this.showMeaning, required this.showHint});

  @override
  State<FlashCardWidget> createState() => _FlashCardWidgetState();
}

class _FlashCardWidgetState extends State<FlashCardWidget> {
  late FlutterTts _flutterTts;

  @override
  void initState() {
    super.initState();
    _flutterTts = FlutterTts();

    // Optional: set language, pitch, and speech rate
    _flutterTts.setLanguage("en-US");
    _flutterTts.setPitch(1.0);
    _flutterTts.setSpeechRate(0.5);
  }

  @override
  void dispose() {
    _flutterTts.stop(); // stop any ongoing speech
    super.dispose();
  }

  Future<void> _speak(String text) async {
    if (text.isEmpty) return;
    await _flutterTts.awaitSpeakCompletion(true);
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return BlocBuilder<AppBloc, AppState>(
      buildWhen: (p, c) => p.wordActivity != c.wordActivity,
      builder: (context, appState) {
        return BlocBuilder<DeckBloc, DeckState>(
          builder: (context, state) {
            return Expanded(
              child: CardSwiper(
                controller: state.controller,
                allowedSwipeDirection: AllowedSwipeDirection.symmetric(horizontal: true),
                cardsCount: state.wordList.length,
                isDisabled: true,
                numberOfCardsDisplayed: state.wordList.isNotEmpty ? 1 : 0,
                isLoop: false,
                backCardOffset: Offset(0, 0),
                padding: EdgeInsets.symmetric(vertical: size.height * 0.02, horizontal: size.width * 0.02),
                cardBuilder: (context, index, percentThresholdX, percentThresholdY) {
                  Word word = state.wordList.elementAt(index);
                  int wordReps = appState.wordActivity[word.id]?.reps ?? 0;
                  bool isViewed = appState.wordActivity[word.id]?.viewed ?? false;

                  // Updated status labels for new 3-repetition SRA system
                  String statusText =
                      wordReps == 0 && !isViewed
                          ? 'deck_new'.tr
                          : wordReps == 1
                          ? 'deck_learning'.tr
                          : wordReps == 2 || wordReps == 3
                          ? 'deck_reviewing'.tr
                          : wordReps >= 4
                          ? 'deck_mastered'.tr
                          : '';

                  // Helper function to calculate next review position
                  int calculateNextReviewPosition(int currentReps, int queueLength) {
                    // Constants from DeckBloc
                    const int quickRepeat = 3;
                    const double mediumPercent = 0.20;
                    const double longPercent = 0.50;

                    if (currentReps == 0) return max(2, min(5, (queueLength * 0.05).round()));
                    if (currentReps == 1) return quickRepeat;
                    if (currentReps == 2) return (queueLength * mediumPercent).round();
                    if (currentReps == 3) return (queueLength * longPercent).round();
                    return -1; // Mastered
                  }

                  // Calculate when user will see this word again (SRA visibility)
                  String nextReviewText = '';
                  if (index == 0 && widget.showMeaning) {
                    // Show next review interval for current card
                    int currentQueueLength = state.wordList.length - 1; // Exclude current card
                    int nextPosition = calculateNextReviewPosition(wordReps, currentQueueLength);
                    if (nextPosition == -1) {
                      nextReviewText = 'word_will_be_mastered'.tr;
                    } else if (nextPosition <= 5) {
                      nextReviewText = 'see_again_very_soon'.tr;
                    } else if (nextPosition <= 15) {
                      nextReviewText = '${'next_review'.tr} ~$nextPosition ${'cards'.tr}';
                    } else {
                      nextReviewText = '${'next_review'.tr} ~$nextPosition ${'cards'.tr} (${'spacing_out'.tr})';
                    }
                  }
                  return Column(
                    children: [
                      Expanded(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.linear,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Theme.of(context).primaryColor,
                            // color: Colors.red,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        word.text,
                                        style: TextStyle(
                                          fontSize: 32,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.volume_up, color: Colors.white, size: 28),
                                        onPressed: () {
                                          _speak(word.text);
                                        },
                                      ),
                                    ],
                                  ),
                                  if (statusText.isNotEmpty)
                                    Positioned(
                                      top: 0,
                                      right: 0,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(8),
                                          color: Get.isDarkMode ? AppColors.bgDarkTertiary : Colors.white,
                                        ),
                                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                                        child: Text(
                                          statusText,
                                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                            color: Get.isDarkMode ? Colors.white : AppColors.textColor,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      AnimatedSize(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.linear,
                        child:
                            (widget.showHint || widget.showMeaning)
                                ? Transform.translate(
                                  offset: Offset(0, -size.height * 0.02),
                                  child: Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: Get.isDarkMode ? AppColors.bgDarkTertiary : Colors.white,
                                      borderRadius: BorderRadius.all(Radius.circular(12)),
                                    ),
                                    constraints: BoxConstraints(maxHeight: size.height * 0.54),
                                    child: SingleChildScrollView(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          // Show hint first (just one example)
                                          if (widget.showHint &&
                                              !widget.showMeaning &&
                                              word.example != null &&
                                              word.example!.isNotEmpty)
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Icon(Icons.lightbulb_outline, color: Colors.orange, size: 20),
                                                    SizedBox(width: 8),
                                                    Text(
                                                      'hint_example_sentence'.tr,
                                                      style: TextStyle(
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: 14,
                                                        color: Colors.orange,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(height: 8),
                                                Text(
                                                  word.example!.first,
                                                  style: TextStyle(
                                                    fontSize: 15,
                                                    fontStyle: FontStyle.italic,
                                                    height: 1.5,
                                                  ),
                                                ),
                                                SizedBox(height: 12),
                                                Text(
                                                  'try_recall_meaning'.tr,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.grey,
                                                    fontStyle: FontStyle.italic,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          // Show full meaning
                                          if (widget.showMeaning) ...[
                                            if (word.meaning != null)
                                              FlashcardMeaningTile(label: '${'meaning'.tr}:', text: word.meaning!),
                                            if (word.customMeaning != null)
                                              FlashcardMeaningTile(
                                                label: '${'custom_meaning'.tr}:',
                                                text: word.customMeaning!,
                                              ),
                                            if (word.example != null)
                                              FlashcardMeaningTile(
                                                label: '${'examples'.tr}:',
                                                listTexts: word.example!,
                                              ),
                                            // Show SRA visibility indicator
                                            if (nextReviewText.isNotEmpty) ...[
                                              SizedBox(height: 12),
                                              Container(
                                                padding: EdgeInsets.all(12),
                                                decoration: BoxDecoration(
                                                  color: Colors.blue.shade50,
                                                  borderRadius: BorderRadius.circular(8),
                                                  border: Border.all(color: Colors.blue.shade200),
                                                ),
                                                child: Row(
                                                  children: [
                                                    Icon(Icons.schedule, size: 18, color: Colors.blue.shade700),
                                                    SizedBox(width: 8),
                                                    Expanded(
                                                      child: Text(
                                                        nextReviewText,
                                                        style: TextStyle(
                                                          fontSize: 13,
                                                          color: Colors.blue.shade700,
                                                          fontWeight: FontWeight.w500,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ],
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                                : const SizedBox.shrink(),
                      ),
                    ],
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
