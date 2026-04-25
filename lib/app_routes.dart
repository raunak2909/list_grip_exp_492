import 'package:flutter/cupertino.dart';
import 'package:list_grip_exp_492/pref_home_page.dart';
import 'package:list_grip_exp_492/setting_page.dart';
import 'package:list_grip_exp_492/splash_page.dart';

import 'detail_page.dart';
import 'home_page.dart';

class AppRoutes{

  static const String ROUTE_SPLASH = "/";
  static const String ROUTE_HOME = "/home";
  static const String ROUTE_SETTING = "/settings";
  static const String ROUTE_DETAIL = "/detail";
  static const String ROUTE_PREF_HOME = "/pref-home";


  static Map<String, WidgetBuilder> mRoutes = {
    ROUTE_SPLASH : (_) => SplashPage(),
    ROUTE_HOME : (_) => HomePage(),
    ROUTE_SETTING : (_) => SettingPage(),
    ROUTE_DETAIL : (_) => DetailPage(),
    ROUTE_PREF_HOME : (_) => PrefHomePage(),
  };

}