import 'package:flutter/material.dart';
import 'package:practice/UTILS/routes.dart';
import 'package:practice/UTILS/routes_names.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
       
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
initialRoute: RouteName.screen1,
onGenerateRoute: Routes.generateRoute,

    );
  }
}