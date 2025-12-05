import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_appp/mainscreen.dart';
import 'package:my_appp/signup.dart';


class Login extends StatefulWidget {
  Login({Key? key}) : super(key: key);

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> with SingleTickerProviderStateMixin {
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
   final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
 final FirebaseAuth auth = FirebaseAuth.instance;


  TabController? tabController;
  Color blueColor = Color.fromRGBO(52, 48, 102, 1);
  Color redcolor = Color.fromRGBO(79, 1, 2, 1);
  String? _validateEmail(String? value){
    if(value == null || value.isEmpty){
      return "plz enter your email";
    }
    return null;
  }
  String? _validatepassword(String? value){
    if(value == null || value.isEmpty){
      return "plz enter your password";
    }
    return null;
  }
  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
  }
  loginauh() async{
   print("111111111");
   try{
    print('111111111');
    await auth.signInWithEmailAndPassword(
      email: emailController.text, password: passController.text,
    );
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MainScreen()));
    
   }
   catch(e){
    final regexp = RegExp(r"\[.*?\]");
    final reg2 = e.toString().replaceAll(regexp, '');
    print('reg2');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(backgroundColor: redcolor,content: Text('$reg2'),));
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
                  height: 500,
                  padding: EdgeInsets.all(10),
                  child: Form(                   
                    key: _formkey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,

                  child: Column(
                    children: [
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        height: 70,
                        child: Image.asset('assets/logo.png'),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        child: Text(
                          'LOGIN',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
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
                          onPressed: () async{
   Navigator.pushReplacement(context, MaterialPageRoute( builder: (context) => MainScreen()));
   if(_formkey.currentState!.validate()){
    _formkey.currentState!.save();
    FocusManager.instance.primaryFocus!.unfocus();
   }
                          },
                          child: Container(
                              width: 200,
                              alignment: Alignment.center,
                              child: Text(
                                'LOGIN',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold),
                              ))),
                      //SizedBox(height: 15,),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            child: Text("Don't have an account?"),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => SignUp()));
                            },
                            child: Container(
                              child: Text(
                                "Sign Up",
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


