
import 'dart:convert';

import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:whatsapp/CameraScreeen.dart';
import 'package:whatsapp/CameraView.dart';
import 'package:whatsapp/customUi/OwnFileCard.dart';
import 'package:whatsapp/customUi/OwnMessageCaard.dart';
import 'package:whatsapp/customUi/ReplyCard.dart';
import 'package:whatsapp/model/MessageModel.dart';
import 'package:whatsapp/model/chatmodel.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:http/http.dart' as http;
class IndividualPage extends StatefulWidget {
  const IndividualPage({super.key, required this.chatModel,required this.sourchat});
 final ChatModel  chatModel;
 final ChatModel  sourchat;

  @override
  State<IndividualPage> createState() => _IndividualPageState();
}

class _IndividualPageState extends State<IndividualPage> {
  bool show =false;
  FocusNode focusNode = FocusNode();
  late IO.Socket socket;
  bool sendButton=false;
  List<MessageModel> messages =[];
  ScrollController  _scrollController = ScrollController();
  TextEditingController _controller =TextEditingController();
  ImagePicker _picker = ImagePicker();
  XFile? file;
  int popTime=0;
  @override
  void initState() {
    super.initState();
    connect();
    focusNode.addListener((){
      if(focusNode.hasFocus){
        setState(() {
          show=false;
        });
      }
    });
  }
  void connect(){
    socket = IO.io("http://192.168.18.41:5000",<String,dynamic>{
      "transports":["websocket"],
      "autoConnect":false,
    });
    socket.connect();
        socket.emit("signin", widget.sourchat.id);

    socket.onConnect((data) {print("Connected");
    socket.on("message", (msg){
      print(msg);
        setMessage("destination",
        msg["message"],
           msg["path"],
        );
         _scrollController.animateTo(
                                    _scrollController.position.maxScrollExtent,
                                     duration: Duration(milliseconds: 300),
                                      curve: Curves.easeOut);

    });    
        });
    print(socket.connected);
  }

void sendMessage(String message, String sourceId, String targetId,String path){
  setMessage("source",message,path);
     socket.emit("message",{"message":message,"sourceId":sourceId,"targetId":targetId,"path":path});
}
  void setMessage(String type,String message,String path){
    MessageModel messageModel = MessageModel(
      message: message, 
      type: type,
      time: DateTime.now().toString().substring(10,16),
      path: path
      );
    setState(() {
      setState(() {
        messages.add(messageModel);
      });
    });
  }
    void onImageSend(String path, String message)async{
       print("Hey there working $message");
       for(int i=0; i<popTime; i++){
        Navigator.pop(context);
       }
       setState(() {
         popTime= 0;
       });
       var request = http.MultipartRequest("POST",Uri.parse("http://192.168.100.6:5000/routes/addImage"));
       request.files.add(await http.MultipartFile.fromPath("img", path,));
        request.headers.addAll({"Content-type": "multipart/form-data",});
        http.StreamedResponse response = await request.send();
        var httpResponse = await http.Response.fromStream(response);
        var data = json.decode(httpResponse.body);
        print(data['path']);
         setMessage("source",message,path);
     socket.emit("message",{"message":message,
     "sourceId":widget.sourchat.id,
     "targetId":widget.chatModel.id,
     "path":data['path']});
    }
  @override
  Widget build(BuildContext context) {
    return Stack(

      children: [
        Image.asset("assets/whatspp_back.png",
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.height,
        fit: BoxFit.cover,
        ),
      Scaffold(
        backgroundColor: Colors.transparent,
         appBar: AppBar(
      backgroundColor: Colors.teal,
      leadingWidth: 70,
      titleSpacing: 0,
      leading: InkWell(
        onTap: (){
          Navigator.pop(context);
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.arrow_back,color: Colors.white,),
            CircleAvatar(
              radius: 20,
              backgroundColor: Colors.blue,
             child:widget.chatModel.isFroup? Icon(Icons.person_3 ,color: Colors.white,): Icon(Icons.person,color: Colors.white,)
            )
          ],
        ),
      ),
      title: InkWell(
        onTap: (){},
        child: Container(
          margin: EdgeInsets.all(6),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.chatModel.name,style: TextStyle(fontSize: 18.5,fontWeight: FontWeight.bold,color: Colors.white,),),
              Text('last seen todat at 12:05',style: TextStyle(fontSize: 13,color: Colors.white, ),)
            ],
          ),
        ),
      ),
      actions: [
        IconButton(onPressed: (){}, icon: Icon(Icons.videocam,color: Colors.white,)),
        IconButton(onPressed: (){}, icon: Icon(Icons.call,color: Colors.white,)),
       PopupMenuButton<String>(
        color: Colors.white,
            onSelected: (value){
            print(value);
            },
            itemBuilder: ( BuildContext){
              return [
            PopupMenuItem(
              child: Text('View Contact'),value: "View Contact",),
              
            PopupMenuItem(
              child: Text('Media, links and docs'),value: "Media links and docs",),
              
            PopupMenuItem(
              child: Text('Whatspp Web'),value: "Whatspp Web",),
              
            PopupMenuItem(
              child: Text('Search'),value: "Search",),
            PopupMenuItem(
              child: Text('Wallpaper'),value: "Wallpaper",),
                PopupMenuItem(
              child: const Text('Mute notification'),
              value: "Mute notification",
                       ),
                ];
              },
            ),
          ],
        ),
        body: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: WillPopScope(
            
            child: Column(
              children: [
                Expanded(
                  
                  child: ListView.builder(
                    controller: _scrollController,
                    shrinkWrap: true,
                    itemCount: messages.length+1,
                    itemBuilder: (context,index){
                     if (index == messages.length) {  
                      return Container(height: 70,);
                      } 
                        if (messages[index].type == "source") {
                          if(messages[index].path != null){
                            return OwnFileCard(path: messages[index].path,
                            message: messages[index].message,
                            time: messages[index].time,
                            );
                          }else{
                        return OwnMessageCard(message: messages[index].message,
                        time:messages[index].time);}
                         } else {
                        return ReplyCard(message: messages[index].message,
                        time: messages[index].time,
                        );
                           }    
                  }  
                  ),
                 
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: 70,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(children: [
                          Container(
                            width: MediaQuery.of(context).size.width - 60,
                            child:
                           Card(
                            margin: EdgeInsets.only(right: 2,left: 2,bottom: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25)
                            ),
                            child: TextFormField(
                    
                              controller: _controller,
                              focusNode: focusNode,
                              textAlignVertical: TextAlignVertical.center,
                              keyboardType: TextInputType.multiline,
                              maxLines: 6,
                              minLines: 1,
                              onChanged: (value){
                                if(value.length>0){
                                  setState(() {
                                    sendButton=true;
                                  });
                                }else{
                                      setState(() {
                                    sendButton=false;
                                  });
                                }
                              },
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: "Type a message",
                                contentPadding: EdgeInsets.all(05),
                                prefixIcon: IconButton(onPressed: (){
                                  focusNode.unfocus();
                                  focusNode.canRequestFocus =false;
                                  setState(() {
                                    show = !show;
                                  });
                                },
                                 icon: Icon(Icons.emoji_emotions,color: Colors.teal)),
                               suffixIcon: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                IconButton(onPressed: (){
                                  showModalBottomSheet(
                                    backgroundColor: Colors.transparent,
                                    context: context,
                                    builder:(builder)=> bottomSheet()
                                  );
                                },
                                 icon: Icon(Icons.attach_file,color: Colors.teal)),
                                IconButton(onPressed: (){
                                    setState(() {
                                     popTime=2;
                                     });
                                     Navigator.push(context, MaterialPageRoute(builder: (builder)=>CameraScreen(
                                    onImageSend: onImageSend,
                                   )));
                                },
                                 icon: Icon(Icons.camera_alt,color: Colors.teal,)),
                               ],)
                              ),
                            
                                
                            ))),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8,right: 5,left: 2),
                            child: CircleAvatar(
                              backgroundColor: Colors.teal,
                              radius: 25,
                              child: IconButton(
                              icon: Icon(
                               sendButton?  Icons.send : Icons.mic,
                                color: Colors.white,),
                                onPressed: (){
                                if(sendButton){
                                  _scrollController.animateTo(
                                    _scrollController.position.maxScrollExtent,
                                     duration: Duration(milliseconds: 300),
                                      curve: Curves.easeOut);
                                 sendMessage(_controller.text,widget.sourchat.id,widget.chatModel.id,"",
                                  );
                                  _controller.clear();
                                  setState(() {
                                    sendButton = false;
                                  });
                              print("Sending message: ${_controller.text}, sourceId: ${widget.sourchat.id}, targetId: ${widget.chatModel.id}");
                    
                                }
                        
                    
                              }, ),
                            ),
                          )
                        ],),
                      show?  emojiSelect() : Container(),
                      ],
                    ),
                  ),
                )
            
              ],
            ),
            onWillPop: (){
              if(show){
                setState(() {
                  show =false;
                });
              }
              else{
                Navigator.pop(context);
              }
              return Future.value(false);
            },
          ),
      
        ),
      ),]
    );
  }
  Widget bottomSheet(){
    return Container(
      height: 278,
      width: MediaQuery.of(context).size.height,
      child: Card(
        margin: EdgeInsets.all(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                
              iconCreation(Icons.insert_drive_file, Colors.indigo,"Document",(){}),
              SizedBox(width: 40,),
              iconCreation(Icons.camera_alt, Colors.pink,"Camera",(){
            setState(() {
                  popTime=3;
                });
              Navigator.push(context, MaterialPageRoute(builder: (builder)=>CameraScreen(
                onImageSend: onImageSend,
              )));

              }),
                SizedBox(width: 40,),
              iconCreation(Icons.insert_photo, Colors.purple,"Gallery",()async{
                setState(() {
                  popTime=2;
                });
             
               file = await _picker.pickImage(source: ImageSource.gallery);
                Navigator.push(context, MaterialPageRoute(
                  builder: (builder)=>CameraViewPage(
                    path: file!.path,
                  onImageSend: onImageSend,
                  ),
                  ));
              }),
          
              ],),
              SizedBox(height: 30,),
               Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                
              iconCreation(Icons.headset, Colors.orange,"Audio",(){}),
              SizedBox(width: 40,),
              iconCreation(Icons.location_pin, Colors.teal,"Location",(){}),
                SizedBox(width: 40,),
              iconCreation(Icons.person, Colors.blue,"Contact",(){}),
          
              ],)
            ],
          ),
        ),
      ),
    );
  }
  Widget iconCreation(IconData icon, Color color,String text, VoidCallback onTap){
    return InkWell(
      onTap: onTap,
      child: Column(children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: color,
              child: Icon(icon,size: 29,color: Colors.white,),
            ),
            SizedBox(height: 5,),
            Text(text,style: TextStyle(fontSize: 12),)
      ],),
    );
  }
 Widget emojiSelect() {
  return SizedBox(
  
    height: 250,
    child: EmojiPicker(
      
      onEmojiSelected: (emoji, category) {
        print(emoji); 
        print(emoji.runtimeType);
        setState(() {
           _controller.text += emoji.toString();
        });
      },
      config:const Config(
    
      ),
    ),
  );
}
}