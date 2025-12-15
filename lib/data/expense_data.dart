import 'package:flutter/material.dart';
import 'package:fluttter_selfcareapp/data/hive_database.dart';
import 'package:fluttter_selfcareapp/datetime/date_time_helper.dart';
import 'package:fluttter_selfcareapp/models/expense_item.dart';

class ExpenseData extends ChangeNotifier {
  final HiveDatabase db = HiveDatabase();

  // List of all expenses
  List<ExpenseItem> overallExpenseList = [];

  // get expense list
  List<ExpenseItem> getAllExpenseList() {
    return overallExpenseList;
  }

  // load data from Hive when app starts
  void prepareData() {
    final data = db.readData();
    overallExpenseList = data;
    notifyListeners(); // 🔥 UI refresh
  }

  // add new expense
  void addNewExpense(ExpenseItem newExpense) {
    overallExpenseList.add(newExpense);
    db.saveData(overallExpenseList);
    notifyListeners();
  }

  // delete expense
  void deleteExpense(ExpenseItem expense) {
    overallExpenseList.remove(expense);
    db.saveData(overallExpenseList);
    notifyListeners();
  }

  // get weekday name
  String getDayName(DateTime dateTime) {
    switch (dateTime.weekday) {
      case DateTime.monday:
        return 'Mon';
      case DateTime.tuesday:
        return 'Tue';
      case DateTime.wednesday:
        return 'Wed';
      case DateTime.thursday:
        return 'Thu';
      case DateTime.friday:
        return 'Fri';
      case DateTime.saturday:
        return 'Sat';
      case DateTime.sunday:
        return 'Sun';
      default:
        return '';
    }
  }

  // get start of week (Sunday)
  DateTime getStartWeekDate() {
    DateTime today = DateTime.now();

    for (int i = 0; i < 7; i++) {
      final date = today.subtract(Duration(days: i));
      if (getDayName(date) == 'Sun') {
        return date;
      }
    }

    return today; // safe fallback
  }

  // calculate daily expense summary
  Map<String, double> calculateDailyExpenseSummary() {
    Map<String, double> dailyExpenseSummary = {};

    for (var expense in overallExpenseList) {
      final String date = convertDateTimeToString(expense.dateTime);
      final double amount = double.tryParse(expense.amount) ?? 0;

      dailyExpenseSummary.update(
        date,
        (value) => value + amount,
        ifAbsent: () => amount,
      );
    }

    return dailyExpenseSummary;
  }
}
