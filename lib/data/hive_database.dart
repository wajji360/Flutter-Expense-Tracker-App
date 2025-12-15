import 'package:fluttter_selfcareapp/models/expense_item.dart';
import 'package:hive/hive.dart';

class HiveDatabase {
  // reference our box
  final _myBox = Hive.box("expense_database2");

  // write data
  void saveData(List<ExpenseItem> allExpense) {
    /*
    Hive can only store strings and dateTime, and not custom objects like ExpenseItem.
    so let's convert ExpenseItem objects into types that can be stored in our db
    */

    List<List<dynamic>> allExpensesFormatted = [];

    for (var expense in allExpense) {
      List<dynamic> expenseFormatted = [
        expense.name,
        expense.amount,
        expense.dateTime,
      ];
      allExpensesFormatted.add(expenseFormatted);
    }

    // Use consistent key in save and read
    _myBox.put("ALL_EXPENSES", allExpensesFormatted);

    print("Data saved: ${allExpensesFormatted.length} items");
  }

  // read data
  List<ExpenseItem> readData() {
    List savedExpenses = _myBox.get("ALL_EXPENSES") ?? [];
    print("Data read: ${savedExpenses.length} items");

    List<ExpenseItem> allExpenses = [];

    for (int i = 0; i < savedExpenses.length; i++) {
      String name = savedExpenses[i][0];
      String amount = savedExpenses[i][1];
      DateTime dateTime = savedExpenses[i][2];

      ExpenseItem expense = ExpenseItem(
        name: name,
        amount: amount,
        dateTime: dateTime,
      );

      allExpenses.add(expense);
    }

    return allExpenses;
  }
}
