class HomeScheduleItem {
  const HomeScheduleItem({
    required this.title,
    required this.timeLabel,
    required this.subtitle,
    required this.meta,
    required this.participants,
    this.avatarCount = 0,
    this.showStatusDot = false,
  });

  final String title;
  final String timeLabel;
  final String subtitle;
  final String meta;
  final List<String> participants;
  final int avatarCount;
  final bool showStatusDot;
}
