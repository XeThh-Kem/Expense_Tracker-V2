import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'views/home_view.dart';
import '../controllers/theme_controller.dart';
void main(){
  runApp(expense_Tracker());
}
class expense_Tracker extends StatelessWidget {
  const expense_Tracker({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(ThemeController());
    return GetMaterialApp(
      title: "Expense Tracker",
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      home: HomeView(),
    );
  }
}
