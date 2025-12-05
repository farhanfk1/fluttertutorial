import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Map Screen",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18,color: Colors.black),),
      ),
      body: Container(
        child: GoogleMap(
          onMapCreated: (GoogleMapController controller){
            _controller.complete(controller);
          },
          initialCameraPosition: CameraPosition(
            target: LatLng(34.001726, 71.500595), zoom: 13,
          ),
          //create single marker
          // markers: {
          //   Marker(
          //     markerId: MarkerId('1'),
          //     position: LatLng(34.001726, 71.500595),
          //     infoWindow: InfoWindow(
          //       title: "XtremeMarketing",
          //       snippet: "address",
          //     )
          //   )
          // },

          // line between two location
          polylines: {
            Polyline(
              polylineId: PolylineId('start'),
              color: Colors.red,
              points: [
                LatLng(33.9093528,71.5015984),
              
                LatLng(34.001726, 71.500595),
              ],
              width: 3,
            )
          },
          
          //create multiple markers
          markers: Set<Marker>.from([
            Marker(
              markerId: MarkerId('1'),
              position: LatLng(33.9093528,71.5015984),
              infoWindow: InfoWindow(
                title: "Masho khel",
                snippet: 'address',
              )
            ),
            Marker(
              markerId: MarkerId("2"),
              position: LatLng(34.001726, 71.500595),
              infoWindow: InfoWindow(
                title: "XtremeMarketing",
                snippet: "address",
              )
            )
          ]),
        ),
      ),
    );
  }
}