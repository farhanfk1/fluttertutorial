
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:state_provider/provider/example_one_provider.dart';

class ExampleOneScreen extends StatefulWidget {
  const ExampleOneScreen({super.key});

  @override
  State<ExampleOneScreen> createState() => _ExampleOneScreenState();
}

class _ExampleOneScreenState extends State<ExampleOneScreen> {
  @override
  Widget build(BuildContext context) {
    print('build');
    return Scaffold(
appBar: AppBar(
  title: Text('subscribe'),
),

body: Column(mainAxisAlignment: MainAxisAlignment.center,
  children: [
       Consumer<ExampleOneProvider>(builder: (context, value, child){
        return     Slider(
              min: 0,
              max: 1,
              value: value.value, onChanged: (val){   
                
            value.setValue(val);
            });
       }),

        Consumer<ExampleOneProvider>(builder: (context, value, child){
        return  Row(
              children: [
                Expanded(
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(value.value),
                    ),
                    child: Center(
                      child: Text('container 1'),
                    ),
                  ),
                ),
                           Expanded(
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(value.value),
                    ),
                    child: Center(
                      child: Text('container 2'),
                    ),
                  ),
                ),
              ],
            );  
       }),
         
           
  ],
),
    );
  }
}