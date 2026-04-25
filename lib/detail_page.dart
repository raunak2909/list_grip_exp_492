import 'package:flutter/material.dart';
import 'package:list_grip_exp_492/app_constants.dart';

class DetailPage extends StatelessWidget {
  String name;
  Color bgColor;

  DetailPage({ this.name = "Raman", this.bgColor = Colors.amber});

  @override
  Widget build(BuildContext context) {

    int index = ModalRoute.of(context)!.settings.arguments as int;

    Map<String, dynamic> mData = AppConstants.mData[index];
    name = mData["name"];
    bgColor = mData["bgColor"];


    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(title: Text(name)
    ),
    );
  }
}
