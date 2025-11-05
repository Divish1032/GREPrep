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

  const FlashCardWidget({super.key, required this.showMeaning});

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
                numberOfCardsDisplayed: 2,
                isLoop: false,
                backCardOffset: Offset(0, 0),
                padding: EdgeInsets.symmetric(vertical: size.height * 0.02, horizontal: size.width * 0.02),
                cardBuilder: (context, index, percentThresholdX, percentThresholdY) {
                  Word word = state.wordList.elementAt(index);
                  int wordReps = appState.wordActivity[word.id]?.reps ?? 0;
                  bool isViewed = appState.wordActivity[word.id]?.viewed ?? false;
                  String statusText =
                      wordReps == 0 && !isViewed
                          ? 'New'
                          : wordReps == 1
                          ? 'Learning'
                          : wordReps == 2
                          ? 'Reviewing'
                          : '';
                  return Column(
                    children: [
                      Expanded(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeInOut,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Theme.of(context).primaryColor,
                            // color: Colors.red,
                            borderRadius: BorderRadius.circular(24),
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
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                        child:
                            widget.showMeaning
                                ? Transform.translate(
                                  offset: Offset(0, -size.height * 0.02),
                                  child: Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: Get.isDarkMode ? AppColors.bgDarkTertiary : Colors.white,
                                      borderRadius: BorderRadius.all(Radius.circular(20)),
                                    ),
                                    constraints: BoxConstraints(maxHeight: size.height * 0.47),
                                    child: SingleChildScrollView(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          if (word.meaning != null)
                                            FlashcardMeaningTile(label: 'Meaning:', text: word.meaning!),
                                          if (word.customMeaning != null)
                                            FlashcardMeaningTile(label: 'Custom Meaning:', text: word.customMeaning!),
                                          if (word.example != null)
                                            FlashcardMeaningTile(label: 'Examples:', listTexts: word.example!),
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
