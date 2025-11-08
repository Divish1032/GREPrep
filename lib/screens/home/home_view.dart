import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:gre_prep/constants/colors.dart';
import 'package:gre_prep/widgets/loading_widget.dart';

import '../../blocs/app/app_bloc.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../models/app_word_activity_model.dart';
import '../../models/deck_model.dart';
import 'widgets/app_drawer.dart';
import 'widgets/category_header.dart';
import 'widgets/deck_card.dart';
import 'widgets/resume_learning_card.dart';
import 'widgets/stats_overview_card.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    context.read<AppBloc>().add(InitializeAppRequested());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: AppDrawer(),
      // appBar: AppBar(),
      body: SafeArea(
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, authState) {
            if (authState == AuthLoading()) {
              return LoadingScreen();
            }
            return CustomScrollView(
              slivers: [
                // Header with settings
                SliverAppBar(
                  floating: true,
                  snap: true,
                  pinned: false,
                  elevation: 0,
                  automaticallyImplyLeading: false,
                  title: Text(
                    'app_name'.tr,
                    style: context.textTheme.headlineSmall?.copyWith(
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  actions: [
                    Builder(
                      builder:
                          (ctx) => IconButton(
                            icon: Icon(
                              FontAwesomeIcons.userGear,
                              size: 22,
                              color: Get.isDarkMode ? AppColors.primaryWhite : AppColors.iconColor,
                            ),
                            onPressed: () => Scaffold.of(ctx).openEndDrawer(),
                            tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
                          ),
                    ),
                    const SizedBox(width: 12),
                  ],
                ),

                // Stats Overview Card
                const StatsOverviewCard(),

                // Resume Learning Card
                const ResumeLearningCard(),

                // Deck Lists
                BlocBuilder<AppBloc, AppState>(
                  builder: (context, state) {
                    if (state.status == AppStateStatus.loading) {
                      return const SliverFillRemaining(child: Center(child: CircularProgressIndicator()));
                    }

                    if (state.status == AppStateStatus.error) {
                      return SliverFillRemaining(
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.error_outline, size: 64, color: Colors.grey.shade400),
                              const SizedBox(height: 16),
                              Text('Error: ${state.errorMessage}'),
                              const SizedBox(height: 16),
                              ElevatedButton.icon(
                                onPressed: () => context.read<AppBloc>().add(InitializeAppRequested()),
                                icon: const Icon(Icons.refresh),
                                label: Text('retry'.tr),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    if (state.status == AppStateStatus.success) {
                      // Categorize decks
                      final (inProgress, notStarted, completed) = _categorizeDecks(state.decks, state.wordActivity);

                      return SliverList(
                        delegate: SliverChildListDelegate([
                          // In Progress Section
                          if (inProgress.isNotEmpty) ...[
                            CategoryHeader(
                              emoji: '🚀',
                              title: 'section_in_progress'.tr,
                              count: inProgress.length,
                              color: Colors.orange.shade700,
                            ),
                            ...inProgress.map(
                              (deck) => Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                                child: DeckCard(deck: deck),
                              ),
                            ),
                          ],

                          // Not Started Section
                          if (notStarted.isNotEmpty) ...[
                            CategoryHeader(
                              emoji: '📘',
                              title: 'section_not_started'.tr,
                              count: notStarted.length,
                              color: Colors.blue.shade700,
                            ),
                            ...notStarted.map(
                              (deck) => Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                                child: DeckCard(deck: deck),
                              ),
                            ),
                          ],

                          // Completed Section
                          if (completed.isNotEmpty) ...[
                            CategoryHeader(
                              emoji: '✅',
                              title: 'section_mastered'.tr,
                              count: completed.length,
                              color: Colors.green.shade700,
                            ),
                            ...completed.map(
                              (deck) => Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                                child: DeckCard(deck: deck),
                              ),
                            ),
                          ],

                          // Bottom spacing
                          const SizedBox(height: 32),
                        ]),
                      );
                    }

                    return const SliverFillRemaining(child: SizedBox());
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  // Helper method to categorize decks
  (List<Deck>, List<Deck>, List<Deck>) _categorizeDecks(List<Deck> decks, Map<String, AppWordActivity> wordActivity) {
    List<Deck> inProgress = [];
    List<Deck> notStarted = [];
    List<Deck> completed = [];

    for (final deck in decks) {
      final total = deck.words.length;
      int viewed = 0;
      int mastered = 0;

      for (final word in deck.words) {
        final activity = wordActivity[word.id];
        if (activity != null) {
          if (activity.viewed) viewed++;
          if (activity.reps >= 4) mastered++;
        }
      }

      if (mastered == total) {
        completed.add(deck);
      } else if (viewed > 0) {
        inProgress.add(deck);
      } else {
        notStarted.add(deck);
      }
    }

    return (inProgress, notStarted, completed);
  }
}
