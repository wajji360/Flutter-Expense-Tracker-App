import 'package:flutter/material.dart';
import 'package:fluttter_selfcareapp/data/expense_data.dart';
import 'package:fluttter_selfcareapp/pages/home_page.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart';

void main() async {
  // initilize hive
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  // open a hive box
  await Hive.openBox("expense_database2");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ExpenseData(),
      builder: (context, child) => const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomePage(),
      ),
    );
  }
}
