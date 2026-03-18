import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';
import '../controllers/expense_controller.dart';

class ChartView extends StatelessWidget {
  const ChartView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ExpenseController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Expense Chart"),
      ),
      body: Obx(() {
        Map<String, double> categoryTotal = {};
        for (var item in controller.expenses) {
          String category = item["category"];
          double amount = item["amount"];
          if (categoryTotal.containsKey(category)) {
            categoryTotal[category] =
                categoryTotal[category]! + amount;
          } else {
            categoryTotal[category] = amount;
          }
        }
        List<PieChartSectionData> sections = [];
        categoryTotal.forEach((key, value) {
          sections.add(
            PieChartSectionData(
              value: value,
              title: "$key\n\$${value.toStringAsFixed(0)}",
              radius: 80,
            ),
          );
        });
        return Center(
          child: PieChart(
            PieChartData(
              sections: sections,
            ),
          ),
        );
      }),
    );
  }
}