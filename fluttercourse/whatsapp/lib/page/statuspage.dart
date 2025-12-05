import 'package:flutter/material.dart';
import 'package:whatsapp/customUi/StatusPage/HeadOwnStatus.dart';
import 'package:whatsapp/customUi/StatusPage/OtherStatus.dart';

class StatusScreenPage extends StatefulWidget {
  const StatusScreenPage({super.key});

  @override
  State<StatusScreenPage> createState() => _StatusScreenPageState();
}

class _StatusScreenPageState extends State<StatusScreenPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
         floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              height: 48,
              child: FloatingActionButton(
                backgroundColor: Colors.blueGrey[100],
                elevation: 8,
                onPressed: (){},
              child: Icon(Icons.edit,color: Colors.blueGrey[900],),
              ),
            ),
            SizedBox(height: 13,),
            FloatingActionButton(
              backgroundColor: Colors.greenAccent[700],
              elevation: 5,
              onPressed: (){},
            child: Icon(Icons.camera_alt),
            )
          ],
         ),
         body: SingleChildScrollView(
          child: Column(
            children: [
            //  SizedBox(height: 10,),
              HeadOwnStatus(),
              Container(
                height: 33,
                width: MediaQuery.of(context).size.width,
                color: Colors.grey[300],
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 13,vertical: 7),
                  child: Text("Recent Updates",style: TextStyle(fontSize: 13,fontWeight: FontWeight.bold),),
                ),
              ),
              OtherStatus(
                name: "Baba",
                imageName: "assets/farhan.jpg",
                time: "01:27",
                isSeen: false,
                statusNum: 1,
              ),
                  OtherStatus(
                name: "Zuhair khan",
                imageName: "assets/farhan.jpg",
                time: "01:27",
                 isSeen: false,
                statusNum: 2,
              ),    OtherStatus(
                name: "Sanan khan",
                imageName: "assets/farhan.jpg",
                time: "01:27",
                 isSeen: false,
                statusNum: 3,
              ),    OtherStatus(
                name: "Nihal khan",
                imageName: "assets/farhan.jpg",
                time: "01:27",
                 isSeen: false,
                statusNum: 4,
              ),    OtherStatus(
                name: "Saim khan",
                imageName: "assets/farhan.jpg",
                time: "01:27",
                 isSeen: false,
                statusNum: 5,
              ),  
              
                       Container(
                height: 33,
                width: MediaQuery.of(context).size.width,
                color: Colors.grey[300],
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 13,vertical: 7),
                  child: Text("Viewed Updates",style: TextStyle(fontSize: 13,fontWeight: FontWeight.bold),),
                ),
              ),
                OtherStatus(
                name: "Farhan khan",
                imageName: "assets/farhan.jpg",
                time: "01:27",
                 isSeen: true,
                statusNum: 6,
              ),    OtherStatus(
                name: "Kamran khan",
                imageName: "assets/farhan.jpg",
                time: "01:27",
                 isSeen: true,
                statusNum: 7,
              ),    OtherStatus(
                name: "Its khan",
                imageName: "assets/farhan.jpg",
                time: "01:27",
                 isSeen: true,
                statusNum: 8,
              ),    OtherStatus(
                name: "NIhal khan",
                imageName: "assets/farhan.jpg",
                time: "01:27",
                 isSeen: true,
                statusNum: 9,
              ),
              SizedBox(height: 10,),
         
            ],
          ),
         ),

          //           ListView.builder(
          //   itemCount: 100,
          //   itemBuilder: (context,index){
          //     return  ListTile(
          //       leading: Container(
          //         decoration: BoxDecoration(
          //           shape: BoxShape.circle,
          //           border: Border.all(
          //             color: Colors.green,
          //             width: 3,
          //           )
          //         ),
          //         child:const CircleAvatar(
          //           backgroundImage: NetworkImage('https://images.pexels.com/photos/3343253/pexels-photo-3343253.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2'),
          //         ),
          //       ),
          //       title:const Text('Farhan khan'),
          //       subtitle:const Text('35 min ago'),
          //     );
            
          // },
          //),
    );
  }
}