import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../blocs/app/app_bloc.dart';

class StatsOverviewCard extends StatelessWidget {
  const StatsOverviewCard({super.key});

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'good_morning'.tr;
    if (hour < 17) return 'good_afternoon'.tr;
    return 'good_evening'.tr;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppBloc, AppState>(
      builder: (context, state) {
        if (state.status != AppStateStatus.success) {
          return const SliverToBoxAdapter(child: SizedBox.shrink());
        }

        // Calculate overall statistics
        final allWords = state.decks.expand((deck) => deck.words).toList();
        final totalWords = allWords.length;
        int viewedWords = 0;
        int learningWords = 0;
        int masteredWords = 0;

        for (final word in allWords) {
          final activity = state.wordActivity[word.id];
          if (activity != null) {
            if (activity.viewed) viewedWords++;
            if (activity.reps == 1) {
              learningWords++;
            } else if (activity.reps >= 4) {
              masteredWords++;
            }
          }
        }

        final username = state.appUser.username.isNotEmpty ? state.appUser.username : 'there';

        return SliverToBoxAdapter(
          child: Container(
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: Get.isDarkMode
                    ? [Color(0xFF1E3A5F), Color(0xFF2D4A6F)]
                    : [Colors.blue.shade50, Colors.purple.shade50],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(25),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Greeting
                Text(
                  '${_getGreeting()}, $username! 👋',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Get.isDarkMode ? Colors.white : Colors.blue.shade900,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'lets_master_words'.tr,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Get.isDarkMode ? Colors.grey.shade300 : Colors.grey.shade700,
                      ),
                ),
                const SizedBox(height: 20),

                // Stats Grid
                Row(
                  children: [
                    Expanded(
                      child: _StatItem(
                        label: 'stats_total'.tr,
                        value: '$totalWords',
                        icon: Icons.library_books,
                        color: Get.isDarkMode ? Colors.blue.shade300 : Colors.blue,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatItem(
                        label: 'stats_viewed'.tr,
                        value: '$viewedWords',
                        icon: Icons.visibility,
                        color: Get.isDarkMode ? Colors.purple.shade300 : Colors.purple,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatItem(
                        label: 'stats_learning'.tr,
                        value: '$learningWords',
                        icon: Icons.school,
                        color: Get.isDarkMode ? Colors.orange.shade300 : Colors.orange,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatItem(
                        label: 'stats_mastered'.tr,
                        value: '$masteredWords',
                        icon: Icons.check_circle,
                        color: Get.isDarkMode ? Colors.green.shade300 : Colors.green,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatItem({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: Get.isDarkMode
            ? Colors.white.withAlpha(20)
            : Colors.white.withAlpha(180),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, size: 24, color: color),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: Get.isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
