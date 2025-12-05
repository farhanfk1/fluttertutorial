import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sharred_prefrances/home.dart';
import 'package:sharred_prefrances/provider/authprovider.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {

  final emailcontroller = TextEditingController();
    final passcontroller = TextEditingController();
        final agecontroller = TextEditingController();

    

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(title:
      
       Text('Login'),
      centerTitle: true,
      automaticallyImplyLeading: false,

      ),
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextFormField(
              controller: emailcontroller,
              decoration: InputDecoration(
                hintText: 'Email'
              ),
            ),
            SizedBox(height: 20,),
                   TextFormField(
                    controller: passcontroller,
              decoration: InputDecoration(
                hintText: 'password'
              ),
            ),
                 SizedBox(height: 20,),
                   TextFormField(
                    controller: agecontroller,
                    keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'age'
              ),
            ),
            SizedBox(height: 40,),
            InkWell(
              onTap: ()async{
               
               authProvider.Login(emailcontroller.toString(),
                passcontroller.toString());


                 SharedPreferences sp = await SharedPreferences.getInstance();
                sp.setString('email', emailcontroller.text.toString() );
                sp.setString('age', agecontroller.text.toString() );
                 // admin ,  student,  teacher
                                sp.setString('usertype', agecontroller.text.toString() );

                 sp.setBool('islogin', true);

                Navigator.push(context, MaterialPageRoute(builder: (context)=> home()));
              },
              child: Container(
                height: 50,
                width: double.infinity,
                color: Colors.green,
                child: Center(child:
                authProvider.loadig ? CircularProgressIndicator(color: Colors.white,): Text('login')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}