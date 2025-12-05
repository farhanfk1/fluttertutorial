import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_provider/provider/theme_changer.dart';

class DarkThemeScreen extends StatefulWidget {
  const DarkThemeScreen({super.key});

  @override
  State<DarkThemeScreen> createState() => _DarkThemeScreenState();
}

class _DarkThemeScreenState extends State<DarkThemeScreen> {
  @override
  Widget build(BuildContext context) {
            final themeChanger = Provider.of<ThemeChanger>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('theme'),
      ),
      body: Column(children: [
       RadioListTile<ThemeMode>(
        title: Text('Light mode'),
        value: ThemeMode.light,
        groupValue: themeChanger.themeMode,
         onChanged: themeChanger.setTheme),

         RadioListTile<ThemeMode>(
        title: Text('dark mode'),
        value: ThemeMode.dark,
        groupValue: themeChanger.themeMode,
         onChanged: themeChanger.setTheme),

         RadioListTile<ThemeMode>(
        title: Text('system mode'),
        value: ThemeMode.system,
        groupValue: themeChanger.themeMode,
         onChanged: themeChanger.setTheme),
      ],),
    );
  }
}