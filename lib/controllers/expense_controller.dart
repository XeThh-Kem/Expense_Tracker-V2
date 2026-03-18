import 'package:expense_traker/database/db_helper.dart';
import 'package:get/get.dart';

class ExpenseController extends GetxController {
  // Explicitly type the RxList to avoid type mismatch errors
  var expenses = <Map<String, dynamic>>[].obs;
  var searchText = "".obs;

  @override
  void onInit() {
    loadExpense();
    super.onInit();
  }

  List<Map<String, dynamic>> get filteredExpenses {
    if (searchText.value.isEmpty) {
      return expenses;
    }
    return expenses.where((item) {
      return item["title"]
          .toString()
          .toLowerCase()
          .contains(searchText.value.toLowerCase());
    }).toList();
  }

  void addExpense(String title, double amount, String category) async {
    final db = await DbHelper.database;
    final Map<String, dynamic> row = {
      "title": title,
      "amount": amount,
      "category": category
    };
    await db.insert("expenses", row);
    expenses.add(row);
  }

  void deleteExpense(int index) {
    expenses.removeAt(index);
  }

  double totalExpense() {
    double total = 0;
    for (var item in expenses) {
      // Cast amount to num first to handle both int and double from DB safely
      total += (item["amount"] as num).toDouble();
    }
    return total;
  }

  void loadExpense() async {
    final db = await DbHelper.database;
    final List<Map<String, dynamic>> data = await db.query("expenses");
    expenses.assignAll(data);
  }
}
