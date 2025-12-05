
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:whatsapp/LoginScreeen.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
//  if (Platform.isAndroid || Platform.isIOS) {
     final cameras = await availableCameras();
//     print('Cameras: $cameras');
//   } else {
//     print('Camera plugin is not supported on this platform.');
//   }
  // if (kIsWeb) {
  //   // Web-specific initialization or fallback
  //   print("Running on Web");
  // } else if (Platform.isAndroid || Platform.isIOS) {
  //   // Mobile-specific initialization
  //   print("Running on ${Platform.operatingSystem}");
  // } else {
  //   // Handle other platforms if necessary
  //   print("Running on ${Platform.operatingSystem}");
  // }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF075E54),
        
      ),
      home: LoginScreen(),
    );
  }
}
