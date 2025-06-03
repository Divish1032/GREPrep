import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:gre_prep/blocs/deck/deck_bloc.dart';
import 'package:gre_prep/screens/flashcards_deck/widgets/flashcard_meaning_tile.dart';

import '../../../models/word_model.dart';

class FlashCardWidget extends StatelessWidget {
  final bool showMeaning;

  const FlashCardWidget({super.key, required this.showMeaning});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return BlocBuilder<DeckBloc, DeckState>(
      builder: (context, state) {
        return Expanded(
          child: CardSwiper(
            controller: state.controller,
            allowedSwipeDirection: AllowedSwipeDirection.symmetric(horizontal: true),
            cardsCount: state.deck.words.length,
            numberOfCardsDisplayed: 2,
            onSwipe: (oldIndex, newIndex, direction) {
              if (direction == CardSwiperDirection.left) {
                context.read<DeckBloc>().add(MarkWorkAsNotKnownRequested(state.deck.words[oldIndex]));
              } else if (direction == CardSwiperDirection.right) {
                context.read<DeckBloc>().add(MarkWorkAsKnownRequested(state.deck.words[oldIndex]));
              }
              return true;
            },
            backCardOffset: Offset(0, 0),
            padding: EdgeInsets.symmetric(vertical: size.height * 0.02, horizontal: size.width * 0.02),
            cardBuilder: (context, index, percentThresholdX, percentThresholdY) {
              Word word = state.deck.words[index];
              return Column(
                children: [
                  Expanded(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                word.text,
                                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                              ),
                              IconButton(
                                icon: const Icon(Icons.volume_up, color: Colors.white, size: 28),
                                onPressed: () {},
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
                        showMeaning
                            ? Transform.translate(
                              offset: Offset(0, -size.height * 0.02),
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.all(Radius.circular(20)),
                                ),
                                constraints: BoxConstraints(maxHeight: size.height * 0.47),
                                child: SingleChildScrollView(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      if (word.meaning != null)
                                        FlashcardMeaningTile(label: 'MEANING:', text: word.meaning!),
                                      if (word.example != null)
                                        FlashcardMeaningTile(label: 'EXAMPLES:', listTexts: word.example!),
                                      if (word.customMeaning != null)
                                        FlashcardMeaningTile(label: 'CUSTOM MEANING:', text: word.customMeaning!),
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
  }
}
