import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:my_appp/login.dart';
import 'package:shared_preferences/shared_preferences.dart';


class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
 final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
 FirebaseFirestore firestore = FirebaseFirestore.instance;
 final FirebaseAuth auth = FirebaseAuth.instance;
 final storage = FirebaseStorage.instance;


  TabController? tabController;
  Color blueColor = Color.fromRGBO(52, 48, 102, 1);
  Color redcolor = Color.fromRGBO(79, 1, 2, 1);
  
  get pickedImage  => null;
  
  get storageRef => null;
  String? _validateusername(String? value){
    if(value == null || value.isEmpty){
      return "plz enter a usernae";
    }
    return null;
  }
  String? _validateEmail(String? value){
    if(value == null || value.isEmpty){
      return "plz enter your email";
    }
    return null;
  }
  String? _validatephone(String? value){
    if(value == null || value.isEmpty){
      return "plz enter your phone no";
    }
    return null;
  }
  String? _validatepassword(String? value){
    if(value == null || value.isEmpty){
      return "plz enter your password";
    }
    return null;
  }
  File? imageFile;
  String? imgUrl;
  pickImage() async{
    final pikedImage = 
    await ImagePicker().pickImage( source: ImageSource.gallery);
    if(pickedImage != null){
      setState(() {
        imageFile = File(pickedImage.path);
      });

      final storageRep = storage.ref().child('images/${pikedImage?.path}');
      await storageRep.putFile(imageFile!);

      final imageUrl = await storageRef.getDownloadURL();
      setState(() {
        imgUrl = imageUrl;
      });
      print(imageUrl);
    }
  }
  @override
  void initState() {
    super.initState();
  }
  List<String> imageUrl = [];
  setlocaldata() async{
   //    final SharedPreferences prefs = await SharedPreferences.getInstance();
 //  prefs.setString('email', emailController.text);
  // prefs.setString('name', nameController.text);
  // prefs.setString('phone', phoneController.text);
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Login()));

  }
  signupmath() async{
   print("111111111");


   try{
    print('111111111');
    await auth.createUserWithEmailAndPassword(
      email: emailController.text, password: passController.text,
    );
          firestore.collection("user").doc(emailController.text).set(
            {
              'email': emailController.text,
              'name': nameController.text,
              'password': passController.text,
              'phone': phoneController.text,
              'image': imgUrl,
              'role': selectval,
              'switch': isSwitched,
            }
          );
             setlocaldata();
   }
   catch(e){
    final regexp = RegExp(r"\[.*?\]");
    final reg2 = e.toString().replaceAll(regexp, '');
    print('reg2');
    print(e);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(backgroundColor: redcolor,content: Text('$reg2'),));
   }
  }
  String selectval='';
  List type = ['Teacher','Studet'];
  bool isSwitched = false;
  void toggleSwitch(bool value){
    if(isSwitched == false){
      setState(() {
        isSwitched = true;
        print(isSwitched);
      });
    }
    else{
      setState(() {
        isSwitched=false;
        print(isSwitched);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: blueColor,
      appBar: AppBar(
        backgroundColor: blueColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Container(
          width: width,
          alignment: Alignment.center,
          // color: ,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 20,
              ),

              Card(
                child: Container(
                  width: width - 40,
                  // height: 500,
                  
                  padding: EdgeInsets.all(10),
                  child: Form(
                    key: _formkey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    children: [
                      imageFile== null?
                      TextButton(onPressed: (){
                        pickImage();
                      },
                       child: Text('chose image')):
                      Container(
                        child: Image.file(imageFile!),
                      ),
                      // SizedBox(
                      //   height: 20,
                      // ),
                      // Container(
                      //   height: 70,
                      //   child: Image.asset('assets/logo.png'),
                      // ),
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        child: Text(
                          'SIGN UP',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      TextFormField(
                        cursorColor: blueColor,
                        controller: nameController,
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          hintText: 'Enter your Name',
                          prefixIcon: Icon(
                            Icons.person,
                            color: blueColor,
                          ),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30)),
                        ),
                        validator: _validateusername,
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      TextFormField(
                        cursorColor: blueColor,
                        controller: phoneController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: 'Enter your Phone#',
                          prefixIcon: Icon(
                            Icons.call,
                            color: blueColor,
                          ),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30)),
                        ),
                        validator: _validatephone,
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      TextFormField(
                        cursorColor: blueColor,
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          hintText: 'Enter your Email',
                          prefixIcon: Icon(
                            Icons.email,
                            color: blueColor,
                          ),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30)),
                        ),
                        validator: _validateEmail,
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      TextFormField(
                        obscureText: true,
                        cursorColor: blueColor,
                        controller: passController,
                        keyboardType: TextInputType.visiblePassword,
                        decoration: InputDecoration(
                          hintText: 'Enter your password',
                          prefixIcon: Icon(
                            Icons.lock,
                            color: blueColor,
                          ),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30)),
                        ),
                        validator: _validatepassword,
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor: MaterialStatePropertyAll(blueColor),
                          ),
                          onPressed: () {
                            setlocaldata();
                        //  if(_formkey.currentState!.validate())
                        //  {
                            //  _formkey.currentState!.save();
                              //FocusManager.instance.primaryFocus!.unfocus();
                             // signupmath();
                      
                          //  }
                            
                          },
                          child: Container(
                              width: 200,
                              alignment: Alignment.center,
                              child: Text(
                                'SIGN UP',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold),
                              ))),
                    Container(
                  child: DropdownButtonFormField(
                    decoration: const InputDecoration(
                      errorBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.transparent)),
                    ),
                    hint: Text('Select type'),
                    isExpanded: true,
                    items: type.map((map){
                      return DropdownMenuItem<String>(
                        value: map,
                       child: Text('$map')
                        );
                    }).toList(), onChanged: (val){
                      selectval= val.toString();
                      print(selectval);
                      setState(() {
                        
                      });
                    }),
                    ),
                    Row(
                      children: [
                        Text('student',style: TextStyle(fontSize: 18),),
                        Switch( onChanged: toggleSwitch,
                        value: isSwitched,
                        activeColor: Colors.blue,
                        activeTrackColor: Colors.white,
                        inactiveTrackColor: Colors.red,
                        inactiveThumbColor: Colors.white,

                        )
                      ],
                    ),         //SizedBox(height: 15,),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            child: Text("Already have an account?"),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => Login()));
                            },
                            child: Container(
                              child: Text(
                                "LOGIN",
                                style: TextStyle(
                                    color: blueColor,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          )
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                    ],
                  ),
                  ),
                ),
              )

              //  Center(
              //   child: Text('Login'),

              // ),
              // Container(
              //   child: TabBar(
              //     controller: tabController,
              //     tabs: [
              //     Text('1st'),
              //     Text('2nd'),
              //     Text('3rd'),

              //   ]),
              // ),
              // Expanded(
              //   child: TabBarView(
              //     controller: tabController,
              //     children: [
              //     Container(color: Colors.red,),
              //     Container(color: Colors.green,),
              //     Container(color: Colors.yellow,),

              //   ]),
              // )
            ],
          ),
        ),
      ),
    );
  }
}

