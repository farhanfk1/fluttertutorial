import 'package:flutter/material.dart';
import 'dart:math';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  Random random = Random();
    int x = 8;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     home: 
     
     Scaffold(
      appBar: AppBar(
        title:const Text('Lottery App'),
        
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
        Center(child: Text('Lotery winning no is 4')),

        SizedBox(height: 20,),
        Container(
          height: 250,
          decoration: BoxDecoration(color: Colors.grey.withOpacity(0.3),
          borderRadius: BorderRadius.circular(10)
          ),
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: x == 4 ? Column(
              children: [
                Icon(Icons.done,color: Colors.green,),
                SizedBox(height: 15,),
               Text('Congratulation you have won the lottery your no is  $x\n ', textAlign: TextAlign.center,) 
              ],
            ) : Column(
              children: [
                Icon(Icons.error,color: Colors.red,),
                SizedBox(height: 15,),
               Text('Bad luck next time your no is $x\n try again ', textAlign: TextAlign.center,) 
              ],
            ),
          ),
        )

        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        x = random.nextInt(10);
        print(x);

        setState(() {
          
        });
      },
      child:const Icon( Icons.refresh),
      ),
    ),
    );
  }
 } 