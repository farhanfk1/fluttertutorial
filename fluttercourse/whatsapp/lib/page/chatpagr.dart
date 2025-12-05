import 'package:flutter/material.dart';
import 'package:whatsapp/customUi/custom_card.dart';
import 'package:whatsapp/model/chatmodel.dart';
import 'package:whatsapp/select_contact.dart';

class ChatPageScreen extends StatefulWidget {
  const ChatPageScreen({super.key,required this.chatModels,required this.sourchat});
  final List<ChatModel> chatModels;
final ChatModel sourchat;
  @override
  State<ChatPageScreen> createState() => _ChatPageScreenState();
}

class _ChatPageScreenState extends State<ChatPageScreen> {
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>
        SelectContact()));
      },
      child:const Icon(Icons.chat),
      ),
    body:  
         ListView.builder(
         itemCount: widget.chatModels.length,
         itemBuilder: (context, index)=>CustomCard(
          chatModel: widget.chatModels[index],
          sourchat: widget.sourchat,
          )
       )
    );
  }
}