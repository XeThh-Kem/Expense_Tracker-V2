import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../controllers/expense_controller.dart';
import '../controllers/theme_controller.dart';
import 'add_expense_view.dart';
import 'chart_view.dart';
class HomeView extends StatelessWidget {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final controller = Get.put(ExpenseController());
    return Scaffold(
      appBar: AppBar(
        title: Text("Expense Tracker"),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){
            Get.to(() => ChartView());
          }, icon: Icon(Icons.pie_chart)),
          Obx(() => IconButton(
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Icon(
                themeController.isDark.value
                    ? Icons.light_mode
                    : Icons.dark_mode,
                key: ValueKey(themeController.isDark.value),
              ),
            ),
            onPressed: () {
              themeController.toggleTheme();
            },
          )),
        ],
      ),
      body: Obx(() {

        Icon getCategoryIcon(String category) {
          switch(category) {

            case "Food":
              return const Icon(Icons.fastfood);
            case "Transport":
              return const Icon(Icons.directions_bus);
            case "Coffee":
              return const Icon(Icons.local_cafe);
            case "Shopping":
              return const Icon(Icons.shopping_bag);

            default:
              return const Icon(Icons.money);

          }
        }
        return Column(
          children: [
            Container(
              padding: EdgeInsets.all(20),
              child: Text("Total Spending : \$${controller.totalExpense()}"
                ,style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ),

            Padding(
                padding: EdgeInsets.all(20),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search...",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onChanged: (value){
                    controller.searchText.value=value;
                  },
                ),
                ),
            Expanded(

              child: RefreshIndicator(onRefresh: () async{
                controller.loadExpense();
              },
                  child: ListView.builder(
                      itemCount: controller.filteredExpenses.length,
                      itemBuilder: (context, index) {
                        final item = controller.filteredExpenses[index];
                        return Dismissible(
                          key: UniqueKey(),
                          onDismissed: (direction) {
                            final item = controller.filteredExpenses[index];
                            int realIndex = controller.expenses.indexOf(item);
                            controller.deleteExpense(realIndex);
                            Get.snackbar(
                              "Delete",
                              "${item["title"]} remove",
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          },
                          child: Card(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            child: ListTile(
                              leading: getCategoryIcon(item["category"]),
                              title: Text(item["title"],
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                              ),),
                              subtitle: Text(item["category"]),
                              trailing: Text("\$${item["amount"]}",style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                                fontSize: 16,
                              ),),
                            ),
                          ),
                        );
                      }
                  )
              ),
                )
          ],
        );
      }),
        floatingActionButton: FloatingActionButton(
        onPressed: (){
      Get.to(() => AddExpenseView());
    },
    child: Icon(Icons.add),
    )
    );

  }
}
