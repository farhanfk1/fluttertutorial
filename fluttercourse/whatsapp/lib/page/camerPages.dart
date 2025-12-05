import 'package:flutter/material.dart';
import 'package:whatsapp/CameraScreeen.dart';

class CameraPage extends StatelessWidget {
  const CameraPage({super.key,});
  
    void onImageSend(String path){
    }
  @override
  Widget build(BuildContext context) {
    return   CameraScreen(
      onImageSend: onImageSend,
    );
  }
}