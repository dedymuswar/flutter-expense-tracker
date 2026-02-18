List<DateTime> getLast6Months() {
  final now = DateTime.now();

  return List.generate(6, (index) {
    return DateTime(now.year, now.month - index);
  });
}
