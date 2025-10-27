import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:gre_prep/constants/colors.dart';
import 'package:gre_prep/widgets/loading_widget.dart';

import '../../blocs/app/app_bloc.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../models/deck_model.dart';
import 'widgets/app_drawer.dart';
import 'widgets/deck_card.dart';
import 'widgets/resume_learning_card.dart';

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
                SliverAppBar(
                  floating: true,
                  snap: true,
                  pinned: false,
                  elevation: 0,
                  // backgroundColor: Colors.blue,
                  bottom: PreferredSize(
                    preferredSize: const Size.fromHeight(20), // height of this bottom widget
                    child: Container(
                      alignment: Alignment.centerLeft,
                      // color: Colors.red,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text('Pick a set to practice', style: context.textTheme.bodyLarge),
                    ),
                  ),
                  automaticallyImplyLeading: false,
                  title: Text(
                    'GRE Flashcards',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.headlineSmall?.copyWith(color: Theme.of(context).primaryColor),
                  ),
                  actions: [
                    // settings button…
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
                ResumeLearningCard(),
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
                              Text('Error: ${state.errorMessage}'),
                              const SizedBox(height: 8),
                              ElevatedButton(
                                onPressed: () => context.read<AppBloc>().add(InitializeAppRequested()),
                                child: const Text('Retry'),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                    if (state.status == AppStateStatus.success) {
                      final decks = state.decks;
                      return SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final Deck deck = decks[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            child: DeckCard(deck: deck),
                          );
                        }, childCount: decks.length),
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
}
