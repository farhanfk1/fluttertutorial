import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
class Profile extends StatefulWidget {
  Profile({Key? key}) : super(key: key);

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  var userlist;
  String? name;
  String? phone;
  String? email;
  String? image;
  
  get item => null;
  getuserdata(){
    firestore.collection('users').doc(email).get().then((value){
//name= value['name'];
     // email= value['email'];
    //  phone= value ['phone'];
      
    });
  }
  @override
  void initState(){
    super.initState();
    getvalues();
  }
  getvalues() async{
           final SharedPreferences prefs = await SharedPreferences.getInstance();
           email= prefs.getString('email');
           setState(() {
             
           });
           print(email);
    getuserdata();

  }
  @override
  Color blueColor = Color.fromRGBO(52, 48, 102, 1);
  Color redcolor = Color.fromRGBO(79, 1, 2, 1);
  Widget build(BuildContext context) {
    var isDark = MediaQuery.of(context).platformBrightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        //titleTextStyle: TextStyle(color: Colors.white),
        backgroundColor: blueColor,
        leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back, color: Colors.white,)),
        title: Text('Profile',style: TextStyle(color: Colors.white),),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(isDark? Icons.sunny : Icons.light,color: Colors.white,))
        ],

        centerTitle: true,
      ),
      body:
      SingleChildScrollView(
        child: Container(margin: EdgeInsets.all(10),
          alignment: Alignment.topCenter,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
            Container(
              
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                color: Colors.red,
              
                borderRadius: BorderRadius.circular(50),
              ),
              child: Image.asset('assets/logo.png'), 
              
            ),
            Container(
              child: Text('Farhan khan ',style: TextStyle(fontSize: 19),),
             
            ),
            Container(
              child: Text('farhankhanbamkhel170@gmail.com'),
            ),
            ElevatedButton(onPressed: (){}, child: Text('Edit Profile'),),
            ListTile(
              leading: IconButton(onPressed: (){}, icon: Icon(Icons.settings)),
              title: Text('Settings'),
              trailing: Icon(Icons.arrow_back_ios),
            )

            // Container(
            //   child: Text('$name'),
            // ),
            // Container(
            //   child: Text('$email'),
            // ),
            // Container(
            //   child: Text('$phone'),
            // )
            ],
          ),
        ),
      )
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      //  Center(
      //   child: Column(
      //     children: [
      //       StreamBuilder<QuerySnapshot>(
      //         stream: firestore.collection('user').snapshots(),
            
      //         builder: ( context, snapshot) {
      //           if(snapshot.hasError){
      //             return Container(
      //               child: Text('Error: ${snapshot.error}'),
      //             );
      //           }
      //           if(snapshot.hasData){
      //             print(snapshot.data!.docs.length);
      //             return ListView.builder(
      //               shrinkWrap: true,
      //               itemCount: snapshot.data!.docs.length,
      //               itemBuilder: (BuildContext context, int index) {
      //                 print(email);
      //                 var item=snapshot.data!.docs[index];
      //                 return  Container(
      //                   child: Column(
      //                     children: [
      //                   Text('${item['name']}'),
      //                   Text('${item['email']}'),
      //                   Text('${item['phone']}'),

      //                     ],
      //                   ),
      //                 );
      //               },
      //             );
      //           }
      //           return Container(
      //             child: Container(),
      //           );
      //         },
      //       ),
      //       TextButton(onPressed: (){
      //          firestore.collection('users').doc('khan@gmail.com').delete();
      //       }, child: Text('update profile'))
      //     ],
      //   ),
      // ),
    );
  }
}