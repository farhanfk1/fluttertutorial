import 'package:flutter/material.dart';
import 'package:my_appp/home.dart';
import 'package:my_appp/login.dart';
import 'package:my_appp/profile.dart';
class MainScreen extends StatefulWidget {
  MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  Color blueColor = Color.fromRGBO(52, 48, 102, 1);
  Color redcolor = Color.fromRGBO(79, 1, 2, 1);
  int selectedIndex=0;
  setindex(int index){
    setState(() {
      selectedIndex=index;
    });
  }
  List<Widget> screens=[Home(),Profile(),Login()];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          //backgroundColor: Colors.cyan,
          currentIndex: selectedIndex,
          showSelectedLabels: true,
          showUnselectedLabels: false,
          selectedItemColor: redcolor,
          unselectedItemColor: blueColor,
          onTap: setindex,
          items: [
          BottomNavigationBarItem(icon: Icon(Icons.home),label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person),label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.login),label: 'Login'),


        ]),
        
       
        body:screens.elementAt(selectedIndex) ,
    
    
      ),
    );
  }
}