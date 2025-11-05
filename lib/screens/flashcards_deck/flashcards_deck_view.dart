import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:gre_prep/constants/colors.dart';
import 'package:gre_prep/screens/flashcards_deck/widgets/deck_complete_card.dart';
import 'package:gre_prep/widgets/error_screen.dart';

import '../../blocs/app/app_bloc.dart';
import '../../blocs/deck/deck_bloc.dart';
import '../../models/app_word_activity_model.dart';
import '../../models/word_model.dart';
import '../../widgets/loading_widget.dart';
import 'widgets/action_button.dart';
import 'widgets/deck_initial_loading.dart';
import 'widgets/flashcard.dart';
import 'widgets/status_indicator.dart';

class FlashcardsDeckView extends StatefulWidget {
  const FlashcardsDeckView({super.key});

  @override
  State<FlashcardsDeckView> createState() => _FlashcardsDeckViewState();
}

class _FlashcardsDeckViewState extends State<FlashcardsDeckView> with TickerProviderStateMixin {
  bool _showMeaning = false;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return BlocBuilder<AppBloc, AppState>(
      buildWhen: (p, c) => p.wordActivity != c.wordActivity,
      builder: (context, appState) {
        return BlocBuilder<DeckBloc, DeckState>(
          builder: (context, state) {
            if (state.isMeaningLoading) {
              return DeckInitialLoading();
            }

            if (state.status == DeckStateStatus.loading) {
              return const LoadingScreen();
            }

            if (state.status == DeckStateStatus.error) {
              return Scaffold(
                backgroundColor: Get.isDarkMode ? AppColors.bgDark : Colors.white,
                body: ErrorScreen(
                  message: 'Failed to load deck. Please try again.',
                  onReload: () {
                    context.read<DeckBloc>().add(InitializeDeckRequested(state.deckId));
                  },
                ),
              );
            }

            int totalWordsCount = state.greDeck.words.length;
            final List<String> deckWordIds = state.greDeck.words.map((a) => a.id).toList();
            List<Word> masteredWords = [];
            List<Word> viewedWords = [];
            List<Word> learningWords = [];
            List<Word> reviewingWords = [];
            for (var wordId in deckWordIds) {
              AppWordActivity? wordActivity = appState.wordActivity[wordId];
              if (wordActivity != null) {
                Word? word = state.greDeck.words.firstWhereOrNull((a) => a.id == wordActivity.wordId);
                if (word != null) {
                  if (wordActivity.reps == 3) {
                    masteredWords.add(word);
                  } else if (wordActivity.reps == 2) {
                    reviewingWords.add(word);
                  } else if (wordActivity.reps == 1) {
                    learningWords.add(word);
                  }
                  if (wordActivity.viewed) {
                    viewedWords.add(word);
                  }
                }
              }
            }

            double progress = viewedWords.length / totalWordsCount;

            return Scaffold(
              backgroundColor: Get.isDarkMode ? AppColors.bgDark : Colors.white,
              appBar: AppBar(
                elevation: 0,
                toolbarHeight: 70,
                titleSpacing: 4,
                title: Text(
                  state.greDeck.deckName,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 20),
                ),
                centerTitle: false,
                flexibleSpace: FlexibleSpaceBar(
                  collapseMode: CollapseMode.none,
                  centerTitle: false,
                  titlePadding: EdgeInsets.only(left: size.width * 0.15, bottom: 2),
                  title: InkWell(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        useSafeArea: true,
                        enableDrag: true,

                        constraints: BoxConstraints(minHeight: 150),
                        showDragHandle: true,
                        isScrollControlled: true,
                        builder: (context) {
                          return DeckWorkList(words: viewedWords, heading: 'Viewed');
                        },
                      );
                    },
                    child: SizedBox(
                      width: size.width * 0.78,
                      child: Row(
                        children: [
                          Text('$totalWordsCount words', style: Theme.of(context).textTheme.titleSmall),
                          SizedBox(width: 8),
                          Expanded(
                            child: TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0, end: progress),
                              duration: const Duration(milliseconds: 800),
                              builder: (context, value, _) {
                                return LinearProgressIndicator(
                                  value: value,
                                  backgroundColor:
                                      Get.isDarkMode ? AppColors.progressBarTrackBackgroundDark : Colors.grey[300],
                                );
                              },
                            ),
                          ),
                          SizedBox(width: size.width * 0.02),
                          Icon(FontAwesomeIcons.circleInfo, size: 16),
                        ],
                      ),
                    ),
                  ),
                  background: Container(color: Theme.of(context).scaffoldBackgroundColor),
                ),
              ),
              body: SafeArea(
                bottom: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: size.height * 0.02),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(topLeft: Radius.circular(40), topRight: Radius.circular(40)),
                          color: Get.isDarkMode ? AppColors.bgDarkSecondary : Colors.grey.shade200,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: size.width * 0.04, vertical: size.height * 0.024),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  StatusIndicator(label: 'Learning', words: learningWords, dotColor: Colors.blue),
                                  StatusIndicator(label: 'Reviewing', words: reviewingWords, dotColor: Colors.grey),
                                  StatusIndicator(label: 'Mastered', words: masteredWords, dotColor: Colors.green),
                                ],
                              ),
                              state.wordList.isNotEmpty && state.wordList.isNotEmpty
                                  ? FlashCardWidget(showMeaning: _showMeaning)
                                  : DeckCompleteCard(
                                    deckName: state.greDeck.deckName,
                                    resetDeck: () {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext _) {
                                          return AlertDialog(
                                            title: const Text('Confirm'),
                                            content: const Text('Are you sure you want to reset this deck?'),
                                            actions: <Widget>[
                                              TextButton(child: const Text('Cancel'), onPressed: () => Get.back()),
                                              TextButton(
                                                child: const Text('Confirm'),
                                                onPressed: () {
                                                  context.read<DeckBloc>().add(ResetDeck());
                                                  Get.back();
                                                },
                                              ),
                                            ],
                                          );
                                        },
                                      );
                                    },
                                  ),
                              SizedBox(height: _showMeaning ? 0 : size.height * 0.04),
                              if (state.wordList.isNotEmpty && state.wordList.isNotEmpty)
                                AnimatedFlashcardButtons(
                                  onDoNotKnowTapped: () async {
                                    Word currentWord = state.wordList[0];
                                    AppWordActivity? currentWordActivity = appState.wordActivity[currentWord.id];
                                    int reps = currentWordActivity?.reps ?? 0;
                                    bool isWordNew = !(currentWordActivity?.viewed ?? false);
                                    if (reps == 0 && isWordNew) {
                                      context.read<DeckBloc>().add(MarkWorkAsKnownRequested(reps + 1));
                                      context.read<DeckBloc>().add(LastSessionDataUpdate(viewedWords.length + 1));
                                    } else {
                                      context.read<DeckBloc>().add(MarkWorkAsNotKnownRequested());
                                    }
                                    setState(() => _showMeaning = false);
                                    await Future.delayed(Duration(milliseconds: 400));
                                  },
                                  onKnowTapped: () async {
                                    Word currentWord = state.wordList[0];
                                    AppWordActivity? currentWordActivity = appState.wordActivity[currentWord.id];
                                    int reps = currentWordActivity?.reps ?? 0;
                                    bool isWordNew = !(currentWordActivity?.viewed ?? false);
                                    if (reps == 0 && isWordNew) {
                                      context.read<DeckBloc>().add(LastSessionDataUpdate(viewedWords.length + 1));
                                    }
                                    context.read<DeckBloc>().add(MarkWorkAsKnownRequested(reps + 1));
                                    setState(() => _showMeaning = false);
                                    await Future.delayed(Duration(milliseconds: 400));
                                  },
                                  showMeaning: () {
                                    setState(() {
                                      _showMeaning = true;
                                    });
                                  },
                                  isMeaningVisible: _showMeaning,
                                ),
                              SizedBox(height: size.height * 0.02),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
