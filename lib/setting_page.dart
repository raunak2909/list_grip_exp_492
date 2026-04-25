import 'package:flutter/material.dart';
import 'package:list_grip_exp_492/my_app_bar.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(
        title: "Setting",
      ),
      /*appBar: AppBar(
        title: Text('Setting Page'),
      ),*/
    );
  }
}
