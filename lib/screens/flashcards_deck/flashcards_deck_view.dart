import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gre_prep/screens/flashcards_deck/widgets/action_button.dart';

import '../../blocs/app/app_bloc.dart';
import '../../blocs/deck/deck_bloc.dart';
import '../../models/app_word_activity_model.dart';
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
            if (state.status == DeckStateStatus.loading) {
              return SizedBox(height: 400, child: Center(child: CircularProgressIndicator()));
            }

            int totalWordsCount = state.deck.words.length;

            final List<String> deckWordIds = state.deck.words.map((a) => a.id).toList();
            int masteredWordsCount = 0;
            int viewedWordsCount = 0;
            int learningWordsCount = 0;
            int reviewingWordsCount = 0;
            for (var wordId in deckWordIds) {
              AppWordActivity? wordActivity = appState.wordActivity[wordId];
              if (wordActivity != null) {
                masteredWordsCount = wordActivity.reps == 3 ? masteredWordsCount + 1 : masteredWordsCount;
                learningWordsCount = wordActivity.reps == 1 ? learningWordsCount + 1 : learningWordsCount;
                //TODO check if else
                reviewingWordsCount = wordActivity.reps == 2 ? reviewingWordsCount + 1 : reviewingWordsCount;
                viewedWordsCount = wordActivity.viewed ? viewedWordsCount + 1 : viewedWordsCount;
              }
            }

            double progress = viewedWordsCount / totalWordsCount;

            return Scaffold(
              backgroundColor: Colors.white,
              appBar: AppBar(
                elevation: 0,
                toolbarHeight: 70,
                titleSpacing: 4,
                title: Text(state.deck.deckName, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500)),
                centerTitle: false,
                flexibleSpace: FlexibleSpaceBar(
                  collapseMode: CollapseMode.none,
                  centerTitle: false,
                  titlePadding: EdgeInsets.only(left: size.width * 0.15, bottom: 2),
                  title: SizedBox(
                    width: size.width * 0.78,
                    child: Tooltip(
                      message: "Words viewed",
                      triggerMode: TooltipTriggerMode.tap,
                      child: Row(
                        children: [
                          Text('$totalWordsCount words', style: Theme.of(context).textTheme.titleMedium),
                          SizedBox(width: 8),
                          Expanded(
                            child: TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0, end: progress),
                              duration: const Duration(milliseconds: 800),
                              builder: (context, value, _) {
                                return LinearProgressIndicator(value: value, backgroundColor: Colors.grey[300]);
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
                          color: Colors.grey.shade200,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: size.width * 0.04, vertical: size.height * 0.024),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  StatusIndicator(label: 'Learning', count: learningWordsCount, dotColor: Colors.blue),
                                  StatusIndicator(
                                    label: 'Reviewing',
                                    count: reviewingWordsCount,
                                    dotColor: Colors.grey,
                                  ),
                                  StatusIndicator(label: 'Mastered', count: masteredWordsCount, dotColor: Colors.green),
                                ],
                              ),
                              FlashCardWidget(showMeaning: _showMeaning),
                              SizedBox(height: _showMeaning ? 0 : size.height * 0.04),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  ActionButton(
                                    icon: Icons.close,
                                    text: "Don't Know",
                                    // onTap: () => context.read<DeckBloc>().add(MarkWorkAsNotKnownRequested(word)),
                                  ),
                                  ActionButton(
                                    icon: Icons.remove_red_eye,
                                    active: _showMeaning,
                                    text: "Meaning",
                                    onTap: () => setState(() => _showMeaning = !_showMeaning),
                                  ),
                                  ActionButton(icon: Icons.thumb_up, active: true, text: "Know"),
                                ],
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
