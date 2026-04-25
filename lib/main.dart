import 'package:flutter/material.dart';
import 'package:list_grip_exp_492/app_routes.dart';
import 'package:list_grip_exp_492/detail_page.dart';
import 'package:list_grip_exp_492/home_page.dart';
import 'package:list_grip_exp_492/setting_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
       colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      //home: HomePage(),
      initialRoute: AppRoutes.ROUTE_SPLASH,
      routes: AppRoutes.mRoutes
    );
  }
}

