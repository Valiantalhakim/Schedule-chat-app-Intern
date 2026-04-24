import 'package:flutter/material.dart';

import '../../../core/constants/app_tokens.dart';
import '../../../core/routing/app_router.dart';
import '../../../shared/widgets/app_bottom_nav_bar.dart';
import 'home_colors.dart';
import 'home_mock_data.dart';
import 'home_text_styles.dart';
import 'models/home_schedule_item.dart';
import 'widgets/home_ai_insight_card.dart';
import 'widgets/home_header.dart';
import 'widgets/home_schedule_card.dart';
import 'widgets/home_section_label.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final TextEditingController _searchController;
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController()
      ..addListener(() {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleSearch() {
    setState(() {
      if (_isSearching) {
        _searchController.clear();
      }
      _isSearching = !_isSearching;
    });
  }

  void _clearSearch() {
    _searchController.clear();
  }

  void _openSettings() {
    Navigator.of(context).pushNamed(AppRouter.settingsRoute);
  }

  List<HomeScheduleItem> _filterSchedules(List<HomeScheduleItem> items) {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) {
      return items;
    }

    return items.where((item) {
      final haystack = [
        item.title,
        item.subtitle,
        item.meta,
        item.timeLabel,
      ].join(' ').toLowerCase();
      return haystack.contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final activeSchedules = _filterSchedules(HomeMockData.activeSchedules);
    final pastSchedules = _filterSchedules(HomeMockData.pastSchedules);
    final hasQuery = _searchController.text.trim().isNotEmpty;
    final hasResults = activeSchedules.isNotEmpty || pastSchedules.isNotEmpty;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.backgroundAlt,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.s14,
                      AppSpacing.s14,
                      AppSpacing.s14,
                      AppSpacing.s24,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HomeHeader(
                          isSearching: _isSearching,
                          searchController: _searchController,
                          onProfileTap: _openSettings,
                          onSearchTap: _toggleSearch,
                          onClearSearch: _clearSearch,
                        ),
                        const SizedBox(height: AppSpacing.s18),
                        const HomeAiInsightCard(),
                        const SizedBox(height: AppSpacing.s18),
                        if (activeSchedules.isNotEmpty) ...[
                          const HomeSectionLabel(label: 'ACTIVE', showDot: true),
                          const SizedBox(height: AppSpacing.s12),
                          ...activeSchedules.map(
                            (item) => Padding(
                              padding: const EdgeInsets.only(bottom: AppSpacing.s10),
                              child: HomeScheduleCard(item: item),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.s10),
                        ],
                        if (pastSchedules.isNotEmpty) ...[
                          const HomeSectionLabel(label: 'PAST', showDot: false),
                          const SizedBox(height: AppSpacing.s12),
                          ...pastSchedules.map(
                            (item) => Padding(
                              padding: const EdgeInsets.only(bottom: AppSpacing.s10),
                              child: HomeScheduleCard(item: item),
                            ),
                          ),
                        ],
                        if (hasQuery && !hasResults)
                          const Padding(
                            padding: EdgeInsets.only(top: AppSpacing.s18),
                            child: Text(
                              'No schedules match your search.',
                              style: HomeTextStyles.cardSubtitle,
                            ),
                          ),
                        SizedBox(
                          height: hasResults ? AppSpacing.s96 : AppSpacing.s24,
                        ),
                      ],
                    ),
                  ),
                ),
                const AppBottomNavBar(
                  activeItem: AppBottomNavItem.schedules,
                ),
              ],
            ),
            Positioned(
              right: AppSpacing.s14,
              bottom: AppSpacing.s96,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).pushNamed(AppRouter.addGuestRoute);
                  },
                  borderRadius: BorderRadius.circular(AppRadius.r12),
                  child: Ink(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: HomeColors.fab,
                      borderRadius: BorderRadius.circular(AppRadius.r12),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x331D71E8),
                          blurRadius: 12,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.add_rounded,
                      color: AppColors.textInverse,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
