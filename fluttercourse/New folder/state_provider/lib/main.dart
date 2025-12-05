import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_provider/provider/auth_provider.dart';
import 'package:state_provider/provider/count_provider.dart';
import 'package:state_provider/provider/example_one_provider.dart';
import 'package:state_provider/provider/favourite_provider.dart';
import 'package:state_provider/provider/theme_changer.dart';
import 'package:state_provider/screen/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CountProvider()),
        ChangeNotifierProvider(create: (_) => ExampleOneProvider()),
        ChangeNotifierProvider(create: (_) => FavouriteItemProvider()),
        ChangeNotifierProvider(create: (_) => ThemeChanger()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),



      ],
      child:Builder(builder: (BuildContext context){
        final themeChanger = Provider.of<ThemeChanger>(context);
        return  MaterialApp(
        debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      themeMode: themeChanger.themeMode,
      theme: ThemeData(
       brightness: Brightness.light,
       primarySwatch: Colors.red,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.yellow,
        primaryColor: Colors.red,

      ),
      home: LoginScreen(),
    );
      }
      )
    );
  }
}

