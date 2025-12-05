import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharred_prefrances/login.dart';
import 'package:sharred_prefrances/provider/authprovider.dart';
import 'package:sharred_prefrances/provider/count_provider.dart';
import 'package:sharred_prefrances/provider/examole_one_provider.dart';
import 'package:sharred_prefrances/provider/favorite_provider.dart';
import 'package:sharred_prefrances/provider/theme_changer_provider.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return   MultiProvider(
     providers: [
      ChangeNotifierProvider(create: (_)=> CountProvider()),
      ChangeNotifierProvider(create: (_)=> ExampleOneProvider()),
      ChangeNotifierProvider(create: (_)=> FavouriteItemProvider()),
      ChangeNotifierProvider(create: (_)=> ThemeChanger()),
      ChangeNotifierProvider(create: (_)=> AuthProvider()),




      
      ],
     child:Builder(builder: (BuildContext context){
      final themeChanger = Provider.of<ThemeChanger>(context);
      return  MaterialApp(
      title: 'Flutter Demo',
      themeMode: themeChanger.themeMode,
      theme: ThemeData(
        brightness: Brightness.light,
      
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.red
      ),
      home:const login(),
    );
     })
     );
    
  }
}

