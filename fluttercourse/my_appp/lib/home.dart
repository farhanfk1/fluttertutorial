import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:my_appp/apitesting.dart';
import 'package:my_appp/login.dart';
import 'package:my_appp/mappage.dart';


class Home extends StatefulWidget {
  Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final FirebaseAuth auth= FirebaseAuth.instance;
  List<Map<String, dynamic>> mainList = [
    {
      'image': 'assets/logo.png',
      'name': 'Hamid',
      'color': Colors.red,
      'title': 'Student'
    },
    {
      'image': 'assets/logo.png',
      'name': 'Arif',
      'color': Colors.green,
      'title': 'Student'
    },
    {
      'image': 'assets/logo.png',
      'name': 'Farhan',
      'color': Colors.blue,
      'title': 'Student'
    },
    {
      'image': 'assets/logo.png',
      'name': 'Shahzaib',
      'color': Colors.yellow,
      'title': 'Student'
    },
    {
      'image': 'assets/logo.png',
      'name': 'Muhib',
      'color': Colors.purple,
      'title': 'Student'
    },
    {
      'image': 'assets/logo.png',
      'name': 'Munir',
      'color': Colors.cyan,
      'title': 'Student'
    },
   
  ];
  Color blueColor = Color.fromRGBO(52, 48, 102, 1);
  Color redcolor = Color.fromRGBO(79, 1, 2, 1);
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        drawer: Drawer(
         // backgroundColor: blueColor.withOpacity(0.3),
          child: ListView(
            children: [
              DrawerHeader(
                decoration: BoxDecoration(color: blueColor),
                child:Column(
                  children: [
                     Image.asset('assets/logo.png',height: 80,),
                     Text('Farhan',style: TextStyle(fontSize: 20,color: Colors.white),),
                  ],
                ) 
               
                      ),
                        ListTile(
                       onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context) => MapScreen() ));
},
                    leading: IconButton(onPressed: (){
                    }, icon: Icon(Icons.map_outlined)),    
                    title: Text('Map'),                    
                      
                       
                      ),
    
                  ListTile(
                       onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => ApiScreen()));
                       },
                     
                        leading:Icon(Icons.person,color: blueColor,),
                        
                        title: Text('Api'),
                      
                      ),
                  ListTile(
                       onTap: () async{
                      auth.signOut();
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> Login()) );
                       },
                      
                        leading:Icon(Icons.logout,color: blueColor,),
                        
                        title: Text('LOGOUT'),
                       
                      ),
            ],
          ),
        ),
          appBar: AppBar(
            title: Text('Home'),
            bottom: TabBar(
                // tabAlignment: TabAlignment.center,
                indicatorColor: redcolor,
                labelColor: redcolor,
                unselectedLabelColor: blueColor,
                dividerColor: Colors.transparent,
                indicatorSize: TabBarIndicatorSize.tab,
                tabs: [
                  Tab(
                    child: Text(
                      'List View',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1),
                    ),
                  ),
                  Tab(
                    child: Text('Grid View',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1)),
                  ),
                ]),
          ),
          body: TabBarView(children: [
            Container(
              padding: EdgeInsets.all(10),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: mainList.length,
                itemBuilder: (BuildContext context, int index) {
                  var item = mainList[index];
                  return Container(
                    margin: EdgeInsets.only(top: 10),
                    child: Card(
                    elevation: 5,
    
                      child: ListTile(
                        subtitle: Text('${item['title']}'),
                        leading: CircleAvatar(
                          child: Image.asset('${item['image']}'),
                        ),
                        title: Text('${item['name']}'),
                        trailing: Icon(Icons.arrow_right),
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
            margin: EdgeInsets.all(10),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  childAspectRatio: 1.02
                ),
                itemCount: mainList.length,
                itemBuilder: (BuildContext context, int index) {
                  var item=mainList[index];
                  return Card(
                    elevation: 5,
    
                    color: item['color'],
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 70,
                          child: Image.asset('${item['image']}'),
                        ),
                        SizedBox(height: 20,),
                        Container(
                          child: Text('${item['name']}',style: TextStyle(color: Colors.white,fontSize: 20),),
                        ),
                         Container(
                          child: Text('${item['title']}',style: TextStyle(color: Colors.white,fontSize: 18)),
                        )
    
                      ],
                    ),
                  );
                },
              ),
            ),
          ])),
    );
  }
}
