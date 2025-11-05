import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../blocs/app/app_bloc.dart';
import '../../../constants/colors.dart';
import '../../../models/last_session.dart';
import '../../../routes/app_routes.dart';
import '../../../utils/app_utility.dart';
import '../../../widgets/custom_button.dart';

class ResumeLearningCard extends StatelessWidget {
  const ResumeLearningCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppBloc, AppState>(
      builder: (context, state) {
        if (state.status == AppStateStatus.success && state.lastSession.isNotEmpty) {
          LastSession session = state.lastSession;
          final progress = session.viewed / session.totalWords;

          return SliverToBoxAdapter(
            child: Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              elevation: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(8), topRight: Radius.circular(8)),
                    ),
                    padding: EdgeInsets.all(10),
                    child: Row(
                      children: [
                        Text(
                          '🔥 Resume Your Practice',
                          style: context.textTheme.titleSmall?.copyWith(color: AppColors.primaryWhite),
                        ),
                        Spacer(),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              session.deckName,
                              style: Theme.of(
                                context,
                              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w500, fontSize: 18),
                            ),
                            if (session.lastActivity != null)
                              Text(
                                'Last: ${AppUtility.timeAgo(session.lastActivity!)}',
                                style: context.textTheme.labelSmall,
                              ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0, end: progress),
                          duration: const Duration(milliseconds: 800),
                          builder: (context, value, _) {
                            return LinearProgressIndicator(
                              value: value,
                              color: AppColors.resumeCardBackgroundColor,
                              backgroundColor:
                                  Get.isDarkMode ? AppColors.progressBarTrackBackgroundDark : Colors.grey.shade100,
                            );
                          },
                        ),

                        const SizedBox(height: 4),
                        Text(
                          '${session.viewed} of ${session.totalWords} words viewed',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(),
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: CustomButton(
                            onPressed: () {
                              Get.toNamed(Routes.flashcardsDeck, parameters: {'deckId': state.lastSession.deckId});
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
            ),
          );
        }
        return const SliverToBoxAdapter(child: SizedBox());
      },
    );
  }
}
