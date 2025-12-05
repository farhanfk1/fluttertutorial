import 'package:flutter/material.dart';
import 'package:whatsapp/customUi/button_card.dart';
import 'package:whatsapp/home_screen.dart';
import 'package:whatsapp/model/chatmodel.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
 late ChatModel sourceChat;
   List<ChatModel> chatModels = [
    ChatModel(time: "04:00",
     name: "Nihal khan",
      icon: Icons.person,
       isFroup: false,
        currentMessage: "Hi every one",
               id: '1',
                    ),
            ChatModel(time: "05:00",
     name: "Zuhair Ali",
      icon: Icons.add,
       isFroup: false,
        currentMessage: "how are you",
            id: '2'),
            ChatModel(time: "05:00",
     name: "Zuhair Ali",
      icon: Icons.person_3,
       isFroup: false,
        currentMessage: "how are you",
        id: '3'),  
          ChatModel(time: "05:00",
     name: "Zuhair Ali",
      icon: Icons.person_3,
       isFroup: false,
        currentMessage: "how are you",
        id: '4'),
            ChatModel(time: "05:00",
     name: "Zuhair Ali",
      icon: Icons.person_3,
       isFroup: false,
        currentMessage: "how are you",
        id: '5'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
   body: ListView.builder(
    itemCount: chatModels.length,
    itemBuilder: (context,index)=>InkWell(
      onTap: (){
       sourceChat= chatModels.removeAt(index);
       Navigator.pushReplacement(context, MaterialPageRoute(builder: (builder)=>home_Screen(
        chatModels: chatModels,
        sourchat: sourceChat,
       )));
      },
      child: ButtonCardScreen(
      name: chatModels[index].name, 
         icon: Icons.person),
    )),
    );
  }
}