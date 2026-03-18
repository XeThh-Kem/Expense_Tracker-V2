import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/expense_controller.dart';

class AddExpenseView extends StatefulWidget {
  const AddExpenseView({super.key});

  @override
  State<AddExpenseView> createState() => _AddExpenseViewState();
}

class _AddExpenseViewState extends State<AddExpenseView> {

  final controller = Get.find<ExpenseController>();

  TextEditingController titleController = TextEditingController();
  TextEditingController amountController = TextEditingController();

  String selectedCategory = "Food";

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Expense"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Title",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Amount",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField(
              initialValue: selectedCategory,
              items: const [

                DropdownMenuItem(
                  value: "Food",
                  child: Text("Food"),
                ),

                DropdownMenuItem(
                  value: "Transport",
                  child: Text("Transport"),
                ),

                DropdownMenuItem(
                  value: "Coffee",
                  child: Text("Coffee"),
                ),

                DropdownMenuItem(
                  value: "Shopping",
                  child: Text("Shopping"),
                ),

              ],
              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
                });
              },
              decoration: const InputDecoration(
                labelText: "Category",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Get.to(() => AddExpenseView());
                String title = titleController.text;
                double amount = double.tryParse(amountController.text) ?? 0;
                if (title.isNotEmpty && amount > 0) {
                  controller.addExpense(
                    title,
                    amount,
                    selectedCategory,
                  );
                  Get.back();
                  Get.snackbar(
                    "Success",
                    "Expense added",
                    snackPosition: SnackPosition.BOTTOM,
                  );

                } else {
                  Get.snackbar("Error", "Invalid input");
                }
              },
              child: const Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}