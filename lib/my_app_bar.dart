import 'package:flutter/material.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget{
  String title;

  MyAppBar({this.title = "Home"});


  @override
  Widget build(BuildContext context) {
    return AppBar(
        leading: InkWell(
          onTap: (){
            Navigator.pop(context);
          },
          child: Container(
            margin: EdgeInsets.all(8),
            width: 40,
            height: 40,
            decoration: BoxDecoration(
                color: Colors.white.withAlpha(20),
                borderRadius: BorderRadius.circular(11)
            ),
            child: Center(
              child: Icon(Icons.arrow_back_ios_new, size: 12,),
            ),
          ),
        ),
        foregroundColor: Colors.white,
        backgroundColor: Color(0xff272525), title: Text(title)
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size(double.infinity, 60);

}