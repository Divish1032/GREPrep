import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import '../../widgets/custom_dialog.dart';
import '../../widgets/loading_widget.dart';
import 'widgets/action_button.dart';
import 'widgets/deck_initial_loading.dart';
import 'widgets/flashcard.dart';

class FlashcardsDeckView extends StatefulWidget {
  const FlashcardsDeckView({super.key});

  @override
  State<FlashcardsDeckView> createState() => _FlashcardsDeckViewState();
}

class _FlashcardsDeckViewState extends State<FlashcardsDeckView> with TickerProviderStateMixin {
  bool _showMeaning = false;
  bool _showHint = false; // Track if user wants hint (example sentence)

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
                  message: 'failed_to_load_deck'.tr,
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
                  // Updated to match new SRA: reps >= 4 means mastered
                  if (wordActivity.reps >= 4) {
                    masteredWords.add(word);
                  } else if (wordActivity.reps == 2 || wordActivity.reps == 3) {
                    // Reviewing: 2nd and 3rd repetition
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

            // Calculate mastered progress
            double masteredProgress = masteredWords.length / totalWordsCount;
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
                      _showProgressOverview(
                        context,
                        masteredWords,
                        learningWords,
                        reviewingWords,
                        viewedWords,
                        totalWordsCount,
                      );
                    },
                    child: SizedBox(
                      width: size.width * 0.78,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Show mastered count prominently
                          Text(
                            '${masteredWords.length}/$totalWordsCount',
                            style: Theme.of(
                              context,
                            ).textTheme.titleSmall?.copyWith(color: Colors.green, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0, end: masteredProgress),
                              duration: const Duration(milliseconds: 800),
                              builder: (context, value, _) {
                                return LinearProgressIndicator(
                                  value: value,
                                  backgroundColor:
                                      Get.isDarkMode ? AppColors.progressBarTrackBackgroundDark : Colors.grey[300],
                                  color: Colors.green,
                                );
                              },
                            ),
                          ),
                          SizedBox(width: size.width * 0.1),
                        ],
                      ),
                    ),
                  ),
                  background: Container(color: Theme.of(context).scaffoldBackgroundColor),
                ),
                actionsPadding: EdgeInsets.only(right: size.width * 0.05),
                actions: [
                  InkWell(
                    onTap: () {
                      _showProgressOverview(
                        context,
                        masteredWords,
                        learningWords,
                        reviewingWords,
                        viewedWords,
                        totalWordsCount,
                      );
                    },
                    child: Icon(FontAwesomeIcons.chartSimple),
                  ),
                ],
              ),
              body: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: size.width * 0.02),
                        child: Column(
                          children: [
                            SizedBox(height: _showMeaning ? 0 : size.height * 0.01),
                            // Removed status indicators to maximize card space
                            // Now accessible via tapping the progress bar in the header
                            state.wordList.isNotEmpty && state.wordList.isNotEmpty
                                ? FlashCardWidget(showMeaning: _showMeaning, showHint: _showHint)
                                : DeckCompleteCard(
                                  deckName: state.greDeck.deckName,
                                  resetDeck: () {
                                    CustomDialog.show(
                                      context: context,
                                      icon: Icons.refresh_rounded,
                                      iconColor: Colors.blue,
                                      title: 'confirm'.tr,
                                      message: 'confirm_reset_deck'.tr,
                                      confirmText: 'confirm'.tr,
                                      isDangerous: false,
                                      onConfirm: () {
                                        context.read<DeckBloc>().add(ResetDeck());
                                      },
                                    );
                                  },
                                ),
                            SizedBox(height: _showMeaning ? 0 : size.height * 0.0),
                            if (state.wordList.isNotEmpty && state.wordList.isNotEmpty)
                              AnimatedFlashcardButtons(
                                onDoNotKnowTapped: () async {
                                  Word currentWord = state.wordList[0];
                                  AppWordActivity? currentWordActivity = appState.wordActivity[currentWord.id];
                                  int reps = currentWordActivity?.reps ?? 0;
                                  bool isWordNew = !(currentWordActivity?.viewed ?? false);

                                  // Mark as "Don't Know" - reset reps to 0
                                  context.read<DeckBloc>().add(MarkWorkAsNotKnownRequested());

                                  // Update viewed count only if this is a new word
                                  if (reps == 0 && isWordNew) {
                                    context.read<DeckBloc>().add(LastSessionDataUpdate(viewedWords.length + 1));
                                  }

                                  HapticFeedback.lightImpact();

                                  setState(() {
                                    _showMeaning = false;
                                    _showHint = false;
                                  });
                                  await Future.delayed(Duration(milliseconds: 400));
                                },
                                onKnowTapped: () async {
                                  Word currentWord = state.wordList[0];
                                  AppWordActivity? currentWordActivity = appState.wordActivity[currentWord.id];
                                  int reps = currentWordActivity?.reps ?? 0;
                                  bool isWordNew = !(currentWordActivity?.viewed ?? false);

                                  // Mark as "Knew" - increment reps
                                  context.read<DeckBloc>().add(MarkWorkAsKnownRequested(reps + 1));

                                  // Update viewed count only if this is a new word
                                  if (reps == 0 && isWordNew) {
                                    context.read<DeckBloc>().add(LastSessionDataUpdate(viewedWords.length + 1));
                                  }

                                  HapticFeedback.lightImpact();

                                  setState(() {
                                    _showMeaning = false;
                                    _showHint = false;
                                  });
                                  await Future.delayed(Duration(milliseconds: 400));
                                },
                                showMeaning: () {
                                  setState(() {
                                    _showMeaning = true;
                                  });
                                },
                                showHint: () {
                                  setState(() {
                                    _showHint = true;
                                  });
                                },
                                isMeaningVisible: _showMeaning,
                                isHintVisible: _showHint,
                              ),
                            SizedBox(height: size.height * 0.02),
                          ],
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

  // Show enhanced Progress Overview bottom sheet
  void _showProgressOverview(
    BuildContext context,
    List<Word> masteredWords,
    List<Word> learningWords,
    List<Word> reviewingWords,
    List<Word> viewedWords,
    int totalWordsCount,
  ) {
    // Calculate session stats
    final int newWordsCount = totalWordsCount - viewedWords.length;

    showModalBottomSheet(
      context: context,
      enableDrag: true,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Text('progress_overview'.tr, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 22)),
                SizedBox(height: 20),

                // 1. Session Stats
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Get.isDarkMode ? AppColors.bgDarkTertiary : Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Get.isDarkMode ? AppColors.bgDarkSecondary : Colors.blue.shade100),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'todays_session'.tr,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Get.isDarkMode ? Colors.blue.shade300 : Colors.blue.shade900,
                        ),
                      ),
                      SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _SessionStatItem(
                            icon: Icons.visibility,
                            label: 'deck_viewed'.tr,
                            value: '${viewedWords.length}',
                          ),
                          _SessionStatItem(icon: Icons.fiber_new, label: 'deck_remaining'.tr, value: '$newWordsCount'),
                          _SessionStatItem(
                            icon: Icons.check_circle,
                            label: 'deck_mastered'.tr,
                            value: '${masteredWords.length}',
                            color: Colors.green,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),

                // 2. Visual Breakdown Chart
                Text('deck_breakdown'.tr, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                SizedBox(height: 12),
                _VisualBreakdownBar(
                  learning: learningWords.length,
                  reviewing: reviewingWords.length,
                  mastered: masteredWords.length,
                  total: totalWordsCount,
                ),
                SizedBox(height: 20),

                // 3. Clickable Learning/Reviewing/Mastered Counts
                Text('word_categories'.tr, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                SizedBox(height: 12),
                _ClickableStatusRow(
                  label: 'deck_learning'.tr,
                  words: learningWords,
                  dotColor: Colors.blue,
                  total: totalWordsCount,
                ),
                SizedBox(height: 8),
                _ClickableStatusRow(
                  label: 'deck_reviewing'.tr,
                  words: reviewingWords,
                  dotColor: Colors.orange,
                  total: totalWordsCount,
                ),
                SizedBox(height: 8),
                _ClickableStatusRow(
                  label: 'deck_mastered'.tr,
                  words: masteredWords,
                  dotColor: Colors.green,
                  total: totalWordsCount,
                ),
                SizedBox(height: 12),
              ],
            ),
          ),
        );
      },
    );
  }
}

// Session stat item for today's session
class _SessionStatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? color;

  const _SessionStatItem({required this.icon, required this.label, required this.value, this.color});

  @override
  Widget build(BuildContext context) {
    final displayColor = color ?? (Get.isDarkMode ? Colors.blue.shade300 : Colors.blue.shade700);
    return Column(
      children: [
        Icon(icon, size: 28, color: displayColor),
        SizedBox(height: 6),
        Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: displayColor)),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Get.isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600),
        ),
      ],
    );
  }
}

// Visual breakdown bar chart
class _VisualBreakdownBar extends StatelessWidget {
  final int learning;
  final int reviewing;
  final int mastered;
  final int total;

  const _VisualBreakdownBar({
    required this.learning,
    required this.reviewing,
    required this.mastered,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final int newWords = total - (learning + reviewing + mastered);
    final double learningPercent = learning / total;
    final double reviewingPercent = reviewing / total;
    final double masteredPercent = mastered / total;
    final double newPercent = newWords / total;

    return Column(
      children: [
        Container(
          height: 24,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Get.isDarkMode ? AppColors.bgDarkSecondary : Colors.grey.shade300),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Row(
              children: [
                if (newWords > 0)
                  Expanded(
                    flex: (newPercent * 100).round(),
                    child: Container(color: Get.isDarkMode ? Colors.grey.shade700 : Colors.grey.shade400),
                  ),
                if (learning > 0)
                  Expanded(
                    flex: (learningPercent * 100).round(),
                    child: Container(color: Get.isDarkMode ? Colors.blue.shade400 : Colors.blue),
                  ),
                if (reviewing > 0)
                  Expanded(
                    flex: (reviewingPercent * 100).round(),
                    child: Container(color: Get.isDarkMode ? Colors.orange.shade400 : Colors.orange),
                  ),
                if (mastered > 0)
                  Expanded(
                    flex: (masteredPercent * 100).round(),
                    child: Container(color: Get.isDarkMode ? Colors.green.shade400 : Colors.green),
                  ),
              ],
            ),
          ),
        ),
        SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _LegendItem(color: Get.isDarkMode ? Colors.grey.shade700 : Colors.grey.shade400, label: 'deck_new'.tr),
            _LegendItem(color: Get.isDarkMode ? Colors.blue.shade400 : Colors.blue, label: 'deck_learning'.tr),
            _LegendItem(color: Get.isDarkMode ? Colors.orange.shade400 : Colors.orange, label: 'deck_reviewing'.tr),
            _LegendItem(color: Get.isDarkMode ? Colors.green.shade400 : Colors.green, label: 'deck_mastered'.tr),
          ],
        ),
      ],
    );
  }
}

// Legend item for visual breakdown
class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(fontSize: 11, color: Get.isDarkMode ? Colors.grey.shade300 : Colors.grey.shade700),
        ),
      ],
    );
  }
}

// Clickable status row
class _ClickableStatusRow extends StatelessWidget {
  final String label;
  final List<Word> words;
  final Color dotColor;
  final int total;

  const _ClickableStatusRow({required this.label, required this.words, required this.dotColor, required this.total});

  @override
  Widget build(BuildContext context) {
    final percentage = total > 0 ? ((words.length / total) * 100).toStringAsFixed(0) : '0';

    return InkWell(
      onTap:
          words.isEmpty
              ? null
              : () {
                showModalBottomSheet(
                  context: context,
                  useSafeArea: true,
                  enableDrag: true,
                  constraints: BoxConstraints(minHeight: 150),
                  showDragHandle: true,
                  isScrollControlled: true,
                  builder: (context) {
                    return SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              Text('$label ${'words'.tr}', style: Theme.of(context).textTheme.headlineSmall),
                              SizedBox(height: 12),
                              ListView.builder(
                                itemCount: words.length,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemBuilder: (_, index) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                                    child: Text(
                                      '${index + 1}. ${words[index].text}',
                                      style: Theme.of(context).textTheme.bodyLarge,
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Get.isDarkMode ? AppColors.bgDarkTertiary : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Container(width: 12, height: 12, decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle)),
            SizedBox(width: 12),
            Expanded(child: Text(label, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500))),
            Text('${words.length}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: dotColor)),
            SizedBox(width: 8),
            Text(
              '($percentage%)',
              style: TextStyle(fontSize: 13, color: Get.isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600),
            ),
            SizedBox(width: 8),
            Icon(Icons.chevron_right, size: 20, color: Get.isDarkMode ? Colors.grey.shade600 : Colors.grey.shade400),
          ],
        ),
      ),
    );
  }
}
