import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:gre_prep/constants/colors.dart';

import '../../blocs/app/app_bloc.dart';
import '../../localization/app_translations.dart';
import '../../localization/locale_service.dart';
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
  late Locale _selectedLocale;

  @override
  void initState() {
    super.initState();
    context.read<AppBloc>().add(InitializeAppRequested());
    _selectedLocale = LocaleService.locale;
  }

  void _onLocaleChanged(Locale? locale) {
    if (locale != null) {
      LocaleService.changeLocale(locale);
      setState(() {
        _selectedLocale = locale;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: AppDrawer(),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              floating: true,
              snap: true,
              pinned: false,
              elevation: 0,
              // Make room for two lines
              expandedHeight: 80, // or whatever height you need
              toolbarHeight: 80, // match expandedHeight if you like
              automaticallyImplyLeading: false,

              flexibleSpace: FlexibleSpaceBar(
                collapseMode: CollapseMode.none,
                centerTitle: false,
                titlePadding: const EdgeInsets.only(left: 16, bottom: 12),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'GRE Flashcards',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.headlineLarge?.copyWith(color: Theme.of(context).primaryColor),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Pick a set to practice',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.bodyLarge,
                    ),
                  ],
                ),
                background: Container(color: Theme.of(context).scaffoldBackgroundColor),
              ),

              actions: [
                // language dropdown…
                Container(
                  decoration: BoxDecoration(
                    color: Get.isDarkMode ? AppColors.bgDarkSecondary : AppColors.primaryLightGrey,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  child: DropdownButton<Locale>(
                    value: _selectedLocale,
                    underline: const SizedBox(),
                    onChanged: _onLocaleChanged,
                    padding: EdgeInsets.zero,
                    isDense: true,
                    items: List.generate(
                      AppTranslations.locales.length,
                      (i) => DropdownMenuItem(
                        value: AppTranslations.locales[i],
                        child: Row(
                          children: [
                            CountryFlag.fromLanguageCode(
                              AppTranslations.locales[i].languageCode,
                              width: 18,
                              height: 18,
                              shape: const Circle(),
                            ),
                            const SizedBox(width: 6),
                            Text(AppTranslations.languageNames[i], style: context.textTheme.bodyMedium),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),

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
                const SizedBox(width: 8),
              ],
            ),

            // Deck list & states
            BlocBuilder<AppBloc, AppState>(
              builder: (context, state) {
                if (state.status == AppStateStatus.success && state.lastSession != null) {
                  return SliverToBoxAdapter(child: ResumeLearningCard(session: state.lastSession!, onResume: () {}));
                }
                return const SliverToBoxAdapter(child: SizedBox());
              },
            ),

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
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        child: DeckCard(deck: deck),
                      );
                    }, childCount: decks.length),
                  );
                }
                return const SliverFillRemaining(child: SizedBox());
              },
            ),
          ],
        ),
      ),
    );
  }
}
