import 'models/home_schedule_item.dart';

class HomeMockData {
  const HomeMockData._();

  static const List<HomeScheduleItem> activeSchedules = [
    HomeScheduleItem(
      title: 'Project Kickoff',
      timeLabel: '2M AGO',
      subtitle: 'Gathering availability...',
      meta: '',
      participants: ['A', 'J', 'M'],
      avatarCount: 2,
    ),
    HomeScheduleItem(
      title: 'Weekly Sync',
      timeLabel: '1H AGO',
      subtitle: 'Session created! Calendar invites sent',
      meta: 'Date: 21 Apr 2026 15:00\nLocation: Starbucks Malaysia',
      participants: ['A', 'C'],
      showStatusDot: true,
    ),
    HomeScheduleItem(
      title: 'Team Dinner',
      timeLabel: '3H AGO',
      subtitle: 'Discussing location options...',
      meta: '',
      participants: ['A', 'J', 'M'],
      avatarCount: 6,
    ),
  ];

  static const List<HomeScheduleItem> pastSchedules = [
    HomeScheduleItem(
      title: 'Client Review',
      timeLabel: 'YESTERDAY',
      subtitle: 'Archived. Meeting completed.',
      meta: '',
      participants: ['E'],
    ),
  ];
}
