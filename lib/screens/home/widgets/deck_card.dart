import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:gre_prep/blocs/app/app_bloc.dart';
import 'package:gre_prep/constants/colors.dart';
import 'package:gre_prep/models/app_word_activity_model.dart';
import 'package:gre_prep/routes/app_routes.dart';

import '../../../models/deck_model.dart';

class DeckCard extends StatelessWidget {
  final Deck deck;

  const DeckCard({super.key, required this.deck});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppBloc, AppState>(
      buildWhen: (p, c) => p.wordActivity != c.wordActivity,
      builder: (context, appState) {
        final total = deck.words.length;
        final List<String> deckWordIds = deck.words.map((a) => a.id).toList();
        int mastered = 0;
        int viewed = 0;
        for (var wordId in deckWordIds) {
          AppWordActivity? wordActivity = appState.wordActivity[wordId];
          if (wordActivity != null) {
            // Fixed: Use >= 4 to match updated SRA algorithm (3 successful reviews before mastery)
            mastered = wordActivity.reps >= 4 ? mastered + 1 : mastered;
            viewed = wordActivity.viewed ? viewed + 1 : viewed;
          }
        }
        final isDeckNew = viewed == 0;
        final isDeckCompleted = mastered == total;

        return InkWell(
          onTap: () {
            Get.toNamed(Routes.flashcardsDeck, parameters: {'deckId': deck.id});
          },
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            color:
                isDeckNew
                    ? (Get.isDarkMode ? AppColors.deckNewDark : AppColors.deckNewLight)
                    : isDeckCompleted
                    ? (Get.isDarkMode ? AppColors.deckCompletedDark : AppColors.deckCompletedLight)
                    : (Get.isDarkMode ? AppColors.deckInProgressDark : AppColors.deckInProgressLight),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(FontAwesomeIcons.solidCircle, size: 6),
                          SizedBox(width: 12),
                          Text(
                            deck.deckName,
                            style: Theme.of(
                              context,
                            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w500, fontSize: 18),
                          ),
                          Spacer(),
                          Text(
                            isDeckNew ? '$total ${'words'.tr}' : '${(mastered / total * 100).toStringAsFixed(0)}%',
                            style: Theme.of(
                              context,
                            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 18),
                          ),
                          if (!isDeckNew) ...{
                            SizedBox(width: 4),
                            Tooltip(
                              message: 'words_mastered_tooltip'.tr,
                              triggerMode: TooltipTriggerMode.tap,
                              child: Icon(FontAwesomeIcons.circleInfo, size: 14),
                            ),
                          },
                        ],
                      ),
                      const SizedBox(height: 8),
                      if (!isDeckNew && !isDeckCompleted) ...{
                        Text(
                          'x_of_y_words_viewed'.tr.replaceAll('@viewed', '$viewed').replaceAll('@total', '$total'),
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(),
                        ),
                        const SizedBox(height: 4),
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0, end: viewed / total),
                          duration: const Duration(milliseconds: 800),
                          builder: (context, value, _) {
                            return LinearProgressIndicator(
                              value: value,
                              color: Get.isDarkMode ? AppColors.deckFooterInProgressDark : AppColors.deckFooterInProgress,
                              backgroundColor:
                                  Get.isDarkMode ? AppColors.progressBarTrackBackgroundDark : Colors.grey.shade100,
                            );
                          },
                        ),
                      },
                    ],
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color:
                        isDeckNew
                            ? (Get.isDarkMode ? AppColors.deckFooterNewDark : AppColors.deckFooterNew)
                            : isDeckCompleted
                            ? (Get.isDarkMode ? AppColors.deckFooterCompletedDark : AppColors.deckFooterCompleted)
                            : (Get.isDarkMode ? AppColors.deckFooterInProgressDark : AppColors.deckFooterInProgress),
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(8), bottomRight: Radius.circular(8)),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Row(
                    children: [
                      Icon(
                        isDeckNew
                            ? FontAwesomeIcons.play
                            : isDeckCompleted
                            ? FontAwesomeIcons.solidCircleCheck
                            : FontAwesomeIcons.clockRotateLeft,
                        size: 16,
                        color: AppColors.primaryWhite,
                      ),
                      Spacer(),
                      Text(
                        isDeckNew
                            ? 'start_your_practice'.tr
                            : isDeckCompleted
                            ? 'mastered_x_words'.tr.replaceAll('@count', '$total')
                            : 'resume_your_practice'.tr,
                        style: context.textTheme.titleMedium?.copyWith(color: AppColors.primaryWhite, fontSize: 15),
                      ),
                      SizedBox(width: 8),
                      Icon(FontAwesomeIcons.arrowRight, color: AppColors.primaryWhite, size: 16),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
