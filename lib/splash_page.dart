import 'dart:async';

import 'package:flutter/material.dart';

import 'app_routes.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {

    Timer(Duration(seconds: 4), (){
      Navigator.pushReplacementNamed(context, AppRoutes.ROUTE_PREF_HOME);
    });


    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: FlutterLogo(size: 70,),
          ),
        ),
      ),
    );
  }
}
