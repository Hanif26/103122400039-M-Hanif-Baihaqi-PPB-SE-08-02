
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Modul 10',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const CameraPage(),
    );
  }
}

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  CameraController? cameraController;
  List<CameraDescription> cameras = [];

  XFile? capturedImage;

  bool isInitializing = true;
  bool isCapturing = false;

  String? cameraError;

  @override
  void initState() {
    super.initState();
    initializeCamera();
  }

  // Menginisialisasi kamera
  Future<void> initializeCamera({
    CameraDescription? selectedCamera,
  }) async {
    if (!mounted) return;

    setState(() {
      isInitializing = true;
      cameraError = null;
    });

    try {
      cameras = await availableCameras();

      if (cameras.isEmpty) {
        throw Exception('Kamera tidak ditemukan pada perangkat.');
      }

      // Secara default menggunakan kamera belakang
      final camera = selectedCamera ??
          cameras.firstWhere(
            (camera) =>
                camera.lensDirection == CameraLensDirection.back,
            orElse: () => cameras.first,
          );

      final oldController = cameraController;
      cameraController = null;

      await oldController?.dispose();

      final newController = CameraController(
        camera,
        ResolutionPreset.high,
        enableAudio: false,
      );

      cameraController = newController;

      await newController.initialize();

      if (!mounted) return;

      setState(() {
        isInitializing = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isInitializing = false;
        cameraError = e.toString();
      });
    }
  }

  // Berpindah antara kamera depan dan belakang
  Future<void> switchCamera() async {
    if (isInitializing || isCapturing || cameras.length < 2) {
      return;
    }

    final currentCamera = cameraController?.description;

    if (currentCamera == null) return;

    final newCamera = cameras.firstWhere(
      (camera) =>
          camera.lensDirection != currentCamera.lensDirection,
      orElse: () => cameras.first,
    );

    await initializeCamera(selectedCamera: newCamera);
  }

  // Mengambil foto
  Future<void> capturePhoto() async {
    final controller = cameraController;

    if (controller == null ||
        !controller.value.isInitialized ||
        isCapturing ||
        isInitializing) {
      return;
    }

    try {
      setState(() {
        isCapturing = true;
      });

      final image = await controller.takePicture();

      if (!mounted) return;

      setState(() {
        capturedImage = image;
        isCapturing = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Foto berhasil diambil!'),
          duration: Duration(seconds: 2),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isCapturing = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal mengambil foto: $e'),
        ),
      );
    }
  }

  // Menampilkan foto dalam Modal Bottom Sheet
  void showCapturedImage() {
    final image = capturedImage;

    if (image == null) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    File(image.path),
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height * 0.65,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'Close',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = cameraController;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Modul 10',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: isInitializing
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : cameraError != null || controller == null ||
                  !controller.value.isInitialized
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.camera_alt_outlined,
                          size: 60,
                          color: Colors.grey,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Kamera tidak tersedia',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          cameraError ?? 'Periksa izin kamera perangkat.',
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: initializeCamera,
                          child: const Text('Coba Lagi'),
                        ),
                      ],
                    ),
                  ),
                )
              : Stack(
                  children: [
                    // Preview kamera
                    Positioned.fill(
                      child: CameraPreview(controller),
                    ),

                    // Thumbnail foto di kanan atas
                    if (capturedImage != null)
                      Positioned(
                        top: 16,
                        right: 16,
                        child: GestureDetector(
                          onTap: showCapturedImage,
                          child: Container(
                            width: 65,
                            height: 65,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.white,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Image.file(
                                File(capturedImage!.path),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),

                    // Tombol kamera dan capture
                    Positioned(
                      bottom: 25,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // Switch Camera
                          IconButton(
                            onPressed: isInitializing || isCapturing
                                ? null
                                : switchCamera,
                            icon: const Icon(
                              Icons.cameraswitch,
                              color: Colors.white,
                              size: 35,
                            ),
                          ),

                          // Capture
                          GestureDetector(
                            onTap: isCapturing || isInitializing
                                ? null
                                : capturePhoto,
                            child: Container(
                              width: 70,
                              height: 70,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 4,
                                ),
                              ),
                              child: isCapturing
                                  ? const Padding(
                                      padding: EdgeInsets.all(18),
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                      ),
                                    )
                                  : const Icon(
                                      Icons.camera_alt,
                                      color: Colors.white,
                                      size: 32,
                                    ),
                            ),
                          ),

                          // Ruang penyeimbang tombol
                          const SizedBox(width: 48),
                        ],
                      ),
                    ),
                  ],
                ),
    );
  }
}
