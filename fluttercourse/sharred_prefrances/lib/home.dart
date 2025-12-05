import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sharred_prefrances/login.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  String email = '', age = '';
   @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadData();
  }
   loadData()async{
  SharedPreferences sp = await SharedPreferences.getInstance();
  email = sp.getString('email') ?? '';
  age = sp.getString('age') ?? '';
  setState(() {
    
  });
     }

  @override
  

  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(title: Text('home'),),

    body: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text('HOME SCREEN'),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('email'),
              Text(email.toString()),
            ],
          ),
         SizedBox(height: 10,),
              Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('age'),
              Text(age.toString()),
            ],
          ),
                      SizedBox(height: 40,),
              InkWell(
                onTap: ()async {
                  SharedPreferences sp = await SharedPreferences.getInstance();
               sp.clear();
    
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> login()));
                },
                child: Container(
                  height: 50,
                  width: double.infinity,
                  color: Colors.green,
                  child: Center(child: Text('logOut')),
                ),
              ),
        ],
      ),
    ),
    );
  }
}