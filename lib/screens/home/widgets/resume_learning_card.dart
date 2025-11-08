import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../blocs/app/app_bloc.dart';
import '../../../constants/colors.dart';
import '../../../models/last_session.dart';
import '../../../routes/app_routes.dart';
import '../../../utils/app_utility.dart';

class ResumeLearningCard extends StatelessWidget {
  const ResumeLearningCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppBloc, AppState>(
      builder: (context, state) {
        if (state.status == AppStateStatus.success && state.lastSession.isNotEmpty) {
          LastSession session = state.lastSession;

          // Calculate mastered words for this deck
          final deck = state.decks.firstWhereOrNull((d) => d.id == session.deckId);
          int mastered = 0;
          if (deck != null) {
            for (var word in deck.words) {
              final wordActivity = state.wordActivity[word.id];
              if (wordActivity != null && wordActivity.reps >= 4) {
                mastered++;
              }
            }
          }

          final progress = session.totalWords > 0 ? mastered / session.totalWords : 0.0;
          final remaining = session.totalWords - session.viewed;
          final estimatedMinutes = (remaining * 0.5).ceil(); // ~30 sec per word

          return SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: Get.isDarkMode
                      ? [Color(0xFF1E3A5F), Color(0xFF2D4A6F)]
                      : [Colors.orange.shade50, Colors.amber.shade50],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(30),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Column(
                  children: [
                    // Header
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: Get.isDarkMode
                              ? [Color(0xFF2563EB), Color(0xFF1D4ED8)]
                              : [AppColors.resumeCardBackgroundColor, Colors.orange.shade600],
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      child: Row(
                        children: [
                          const Text('🔥', style: TextStyle(fontSize: 24)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'resume_your_practice'.tr,
                                  style: context.textTheme.titleMedium?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if (session.lastActivity != null)
                                  Text(
                                    'last_studied'.tr.replaceAll('@time', AppUtility.timeAgo(session.lastActivity!)),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.white70,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Content
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        children: [
                          // Circular Progress
                          SizedBox(
                            height: 100,
                            width: 100,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                TweenAnimationBuilder<double>(
                                  tween: Tween(begin: 0, end: progress),
                                  duration: const Duration(milliseconds: 1200),
                                  builder: (context, value, _) {
                                    return CustomPaint(
                                      size: const Size(100, 100),
                                      painter: _CircularProgressPainter(
                                        progress: value,
                                        progressColor: Get.isDarkMode
                                            ? Color(0xFF60A5FA)
                                            : AppColors.resumeCardBackgroundColor,
                                        backgroundColor: Get.isDarkMode
                                            ? AppColors.bgDark
                                            : Colors.grey.shade200,
                                      ),
                                    );
                                  },
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '${(progress * 100).toStringAsFixed(0)}%',
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Get.isDarkMode ? Colors.white : Colors.black87,
                                      ),
                                    ),
                                    Text(
                                      'stats_mastered'.tr,
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Get.isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 20),

                          // Deck Info
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  session.deckName,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 8),
                                _InfoChip(
                                  icon: Icons.remove_red_eye,
                                  label: 'x_of_y_words_viewed'.tr.replaceAll('@viewed', '${session.viewed}').replaceAll('@total', '${session.totalWords}'),
                                  color: Get.isDarkMode ? Color(0xFF93C5FD) : Colors.blue,
                                ),
                                const SizedBox(height: 6),
                                _InfoChip(
                                  icon: Icons.access_time,
                                  label: '~$estimatedMinutes ${'min_left'.tr}',
                                  color: Get.isDarkMode ? Color(0xFF86EFAC) : Colors.green,
                                ),
                                const SizedBox(height: 12),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      Get.toNamed(Routes.flashcardsDeck,
                                          parameters: {'deckId': state.lastSession.deckId});
                                    },
                                    icon: const Icon(Icons.play_arrow, size: 20),
                                    label: Text('continue_learning'.tr),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Get.isDarkMode
                                          ? Color(0xFF2563EB)
                                          : AppColors.resumeCardBackgroundColor,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        return const SliverToBoxAdapter(child: SizedBox());
      },
    );
  }
}

// Info chip widget
class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _InfoChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: Get.isDarkMode ? Colors.grey.shade300 : Colors.grey.shade700,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

// Circular progress painter
class _CircularProgressPainter extends CustomPainter {
  final double progress;
  final Color progressColor;
  final Color backgroundColor;

  _CircularProgressPainter({
    required this.progress,
    required this.progressColor,
    required this.backgroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final strokeWidth = 8.0;

    // Background circle
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius - strokeWidth / 2, backgroundPaint);

    // Progress arc
    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    const startAngle = -math.pi / 2; // Start from top
    final sweepAngle = 2 * math.pi * progress;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - strokeWidth / 2),
      startAngle,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_CircularProgressPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
