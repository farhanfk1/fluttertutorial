import 'dart:math';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:whatsapp/CameraView.dart';
import 'package:whatsapp/VideoView.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({Key? key, required this.onImageSend}) : super(key: key);

  final Function onImageSend;

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? _cameraController;
  Future<void>? cameraValue;
  bool isRecording = false;
  bool flash = false;
  bool iscamerafront = true;
  double transform = 0;
  List<CameraDescription> cameras = [];

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  void _initializeCamera() async {
    try {
      cameras = await availableCameras();
      if (cameras.isNotEmpty) {
        _cameraController = CameraController(cameras[0], ResolutionPreset.high);
        cameraValue = _cameraController!.initialize();
        setState(() {});
      } else {
        debugPrint("No cameras available");
      }
    } catch (e) {
      debugPrint("Error initializing camera: $e");
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          FutureBuilder(
            future: cameraValue,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done &&
                  _cameraController != null &&
                  _cameraController!.value.isInitialized) {
                return SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  child: CameraPreview(_cameraController!),
                );
              } else if (snapshot.hasError) {
                return const Center(
                  child: Text("Camera initialization failed"),
                );
              } else {
                return const Center(child: CircularProgressIndicator());
              }
            },
          ),
          Positioned(
            bottom: 0.0,
            child: Container(
              padding: const EdgeInsets.only(top: 5, bottom: 5),
              color: Colors.black,
              width: MediaQuery.of(context).size.width,
              child: Column(
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      IconButton(
                        onPressed: () {
                          if (_cameraController == null) return;
                          setState(() {
                            flash = !flash;
                          });
                          flash
                              ? _cameraController!.setFlashMode(FlashMode.torch)
                              : _cameraController!.setFlashMode(FlashMode.off);
                        },
                        icon: Icon(
                          flash ? Icons.flash_on : Icons.flash_off,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      GestureDetector(
                        onLongPress: () async {
                          if (_cameraController == null ||
                              !_cameraController!.value.isInitialized) {
                            debugPrint("Camera is not initialized");
                            return;
                          }
                          try {
                            await _cameraController!.startVideoRecording();
                            setState(() {
                              isRecording = true;
                            });
                          } catch (e) {
                            debugPrint("Error starting video recording: $e");
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Failed to start video recording"),
                              ),
                            );
                          }
                        },
                        onLongPressUp: () async {
                          if (_cameraController == null ||
                              !_cameraController!.value.isInitialized) {
                            debugPrint("Camera is not initialized");
                            return;
                          }
                          try {
                            XFile videoPath =
                                await _cameraController!.stopVideoRecording();
                            setState(() {
                              isRecording = false;
                            });
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (builder) =>
                                    VideoViewPage(path: videoPath.path),
                              ),
                            );
                          } catch (e) {
                            debugPrint("Error stopping video recording: $e");
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Failed to stop video recording"),
                              ),
                            );
                          }
                        },
                        onTap: () {
                          if (!isRecording) takePhoto(context);
                        },
                        child: isRecording
                            ? const Icon(Icons.radio_button_on,
                                color: Colors.red, size: 80)
                            : const Icon(Icons.panorama_fish_eye,
                                color: Colors.white, size: 70),
                      ),
                      IconButton(
                        onPressed: () async {
                          if (_cameraController == null) return;
                          setState(() {
                            iscamerafront = !iscamerafront;
                            transform = transform + pi;
                          });
                          int cameraPos = iscamerafront ? 0 : 1;
                          _cameraController = CameraController(
                              cameras[cameraPos], ResolutionPreset.high);
                          cameraValue = _cameraController!.initialize();
                          setState(() {});
                        },
                        icon: Transform.rotate(
                          angle: transform,
                          child: const Icon(
                            Icons.flip_camera_ios,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Hold for video, Tap for photo",
                    style: TextStyle(color: Colors.white),
                    textAlign: TextAlign.center,
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void takePhoto(BuildContext context) async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      debugPrint("Camera is not initialized");
      return;
    }

    try {
      final XFile photo = await _cameraController!.takePicture();
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (builder) =>
              CameraViewPage(path: photo.path, onImageSend: widget.onImageSend),
        ),
      );
    } catch (e) {
      debugPrint("Error taking photo: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to take photo")),
      );
    }
  }
}
