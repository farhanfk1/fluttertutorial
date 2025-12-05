import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharred_prefrances/provider/favorite_provider.dart';
class MyFavorutScreen extends StatefulWidget {
  const MyFavorutScreen({super.key});

  @override
  State<MyFavorutScreen> createState() => _MyFavorutScreenState();
}

class _MyFavorutScreenState extends State<MyFavorutScreen> {
  
  @override
  Widget build(BuildContext context) {
    final favouriteProvider = Provider.of<FavouriteItemProvider>(context);
    return Scaffold(

   appBar: AppBar(
    title: Text('favourite App'),
    actions: [
      InkWell(
        onTap: (){
          Navigator.pop(context, MaterialPageRoute(builder: (context)=> MyFavorutScreen()));
        },
        child: Icon(Icons.favorite)),
      SizedBox(width: 20,)
    ],
   ),
   body: Column(children: [
             Expanded(
               child: ListView.builder(
                itemCount:  favouriteProvider.selectedItem.length,
                itemBuilder: (context, index){
                return Consumer<FavouriteItemProvider>(builder: (context, value, child){
                  return ListTile(
                  onTap: (){
                    if(value.selectedItem.contains(index)){
                     value.removeItem(index);
                    }else{
                     value.addItem(index);

                    }
                    
                  },
                  title: Text('item'+index.toString()),
                  trailing: Icon(
                   value.selectedItem.contains(index)? Icons.favorite : Icons.favorite_border_outlined),
                );
                });
               }),
             )
   ],),
    );
  }
}