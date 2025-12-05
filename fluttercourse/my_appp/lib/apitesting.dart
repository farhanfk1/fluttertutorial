import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
class ApiScreen extends StatefulWidget {
  const ApiScreen({Key? key}) : super(key: key);

  @override
  State<ApiScreen> createState() => _ApiScreenState();
}

class _ApiScreenState extends State<ApiScreen> {
  List dataList = [];
  getApiMethod() async{
    print("star");
    try{
      String listmapurl = "https://dummyjson.com/products";
      var request = http.Request('GET',Uri.parse("$listmapurl"));
      request.headers.addAll({'Content-Type': 'application/json'});
      http.StreamedResponse streamedResponse = await request.send();
      http.Response response = await http.Response.fromStream(streamedResponse);
      print(response.statusCode);
      if(response.statusCode==200){
        var decode = await json.decode(response.body);
       // listmapurl= decode;
        dataList= decode['products'];
        print(dataList);
        setState(() {

        });
      }

    }catch(e){
      print(e);

    }
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getApiMethod();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: Text("API SCREEN",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.black),),
      ),
      body: Container(
             child: ListView.builder(
               itemCount: dataList.length,
               itemBuilder: (BuildContext context, int index){
                 var item = dataList[index];
                 return Container(
                   child: Column(
                     children: [
                       Text('${item['id']}'),
                       Text('${item['title']}'),
                     ],
                   ),
                 );
               },
             ),
      ),
    );
  }
}