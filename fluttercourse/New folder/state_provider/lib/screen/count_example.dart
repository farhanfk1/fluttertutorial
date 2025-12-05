import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_provider/provider/count_provider.dart';

class countExample extends StatefulWidget {
  const countExample({super.key});

  @override
  State<countExample> createState() => _countExampleState();
}

class _countExampleState extends State<countExample> {
  @override
  Widget build(BuildContext context) {
    final countProvider = Provider.of<CountProvider>(context, listen: false);
   print('build');
    return Scaffold(
      appBar: AppBar(
        title: Text('subscribe'),
      ),
      body: Center(
        child: Consumer<CountProvider>(builder: (context, value, child){
          return Text(value.count.toString(),
        style: TextStyle(fontSize: 50));
        })
        ),
           floatingActionButton: FloatingActionButton(
        onPressed: (){
          countProvider.setCount();
        },
                  child: Icon(Icons.add),

        ),
      );
   
    
  }
}