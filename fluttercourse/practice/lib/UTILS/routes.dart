

import 'package:flutter/material.dart';
import 'package:practice/UTILS/routes_names.dart';
import 'package:practice/screeen1.dart';
import 'package:practice/screen2.dart';
import 'package:practice/screen3.dart';

class Routes{

  static Route<dynamic> generateRoute(RouteSettings settings){
    switch(settings.name){
   
      case RouteName.screen1:
      return MaterialPageRoute(builder: (context)=> const Screen1());
      case RouteName.screen2:
      return MaterialPageRoute(builder: (context)=>  Screen2(data:  settings.arguments as Map,));
      case RouteName.screen3:
      return MaterialPageRoute(builder: (context)=> const Screen3());
      default:
      return MaterialPageRoute(builder: (context){
        return  const Scaffold(
        body: Center( child: Text('No route defined'),),
        );  
      }
      );
    }
  }

}