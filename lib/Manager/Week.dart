class Week {
  DateTime now = DateTime.now();
  int currentday;
  int theday;
  List<int> days = [];

  Week()
      : currentday = DateTime.now().weekday,
        theday = DateTime.now().day;

  void getWeekBatch() {
    int daystoMonday = now.weekday - 1;

    DateTime monday = now.subtract(Duration(days: daystoMonday));

    days.clear(); // reset list

    void getWeekBatch() {
      int daystoMonday = now.weekday - 1;
      DateTime monday = now.subtract(Duration(days: daystoMonday));

      days.clear();

      for (int i = 0; i < 5; i++) {
        days.add(monday.add(Duration(days: i)).day);
      }
    }
  }
}
