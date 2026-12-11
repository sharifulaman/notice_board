enum NoticeCategory {
  exams('filter_exams'),
  classes('filter_classes'),
  general('filter_general');

  const NoticeCategory(this.labelKey);
  final String labelKey;

  static NoticeCategory parse(String value) => NoticeCategory.values.firstWhere(
    (c) => c.name == value.toLowerCase(),
    orElse: () => general,
  );
}
