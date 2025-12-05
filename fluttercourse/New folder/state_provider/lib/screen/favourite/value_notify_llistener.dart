import 'package:flutter/material.dart';

class NotifyListenerScreen extends StatelessWidget {
   NotifyListenerScreen({super.key});
   ValueNotifier<int> _counter = ValueNotifier<int>(0);
   ValueNotifier<bool> toogle = ValueNotifier<bool>(false);
  @override
  Widget build(BuildContext context) {
    print('build');
    return Scaffold(
      appBar: AppBar(
        title: Text('Subscribe'),
      ),
      body:Column(
        children: [
          ValueListenableBuilder(
            valueListenable: toogle,
             builder: (context, value, child){
              return      TextFormField(
            obscureText: toogle.value,
            decoration: InputDecoration(
              hintText: 'password',
              suffix: InkWell(
                onTap: (){
                  toogle.value = !toogle.value;
                },
                child: Icon(toogle.value? Icons.visibility_off_outlined :   Icons.visibility)),
            ),
          );
             }),
     
           Center(
        child: ValueListenableBuilder
        (valueListenable: _counter,
         builder: (context, value, child){
          return Text(_counter.value.toString(),style: TextStyle(fontSize: 50),);
         })
      ),
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        _counter.value++;
        print(_counter.value.toString());
      },
      child: Icon(Icons.add),),
    );
  }
}