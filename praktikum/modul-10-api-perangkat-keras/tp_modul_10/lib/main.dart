
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  List<CameraDescription> cameras = [];

  try {
    cameras = await availableCameras();
  } catch (e) {
    debugPrint('Gagal mendapatkan kamera: $e');
  }

  runApp(MyApp(cameras: cameras));
}

class MyApp extends StatelessWidget {
  final List<CameraDescription> cameras;

  const MyApp({
    super.key,
    required this.cameras,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TP Modul 10',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: CameraPage(cameras: cameras),
    );
  }
}

class CameraPage extends StatefulWidget {
  final List<CameraDescription> cameras;

  const CameraPage({
    super.key,
    required this.cameras,
  });

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  CameraController? cameraController;

  CameraLensDirection currentDirection =
      CameraLensDirection.back;

  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    initializeCamera();
  }

  // Inisialisasi kamera
  Future<void> initializeCamera() async {
    if (!mounted) return;

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      if (widget.cameras.isEmpty) {
        throw Exception('Kamera tidak ditemukan.');
      }

      // Memilih kamera berdasarkan arah lensa
      final matchingCameras = widget.cameras.where(
        (camera) =>
            camera.lensDirection == currentDirection,
      );

      late CameraDescription selectedCamera;

      if (matchingCameras.isNotEmpty) {
        selectedCamera = matchingCameras.first;
      } else {
        selectedCamera = widget.cameras.first;
        currentDirection = selectedCamera.lensDirection;
      }

      final controller = CameraController(
        selectedCamera,
        ResolutionPreset.high,
        enableAudio: false,
      );

      cameraController = controller;

      await controller.initialize();

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    } catch (e) {
      debugPrint('Camera error: $e');

      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = e.toString();
      });
    }
  }

  // Mengganti kamera depan dan belakang
  Future<void> switchCamera() async {
    if (isLoading || widget.cameras.length < 2) {
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    final oldController = cameraController;
    cameraController = null;

    await oldController?.dispose();

    currentDirection =
        currentDirection == CameraLensDirection.back
            ? CameraLensDirection.front
            : CameraLensDirection.back;

    await initializeCamera();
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
      backgroundColor: Colors.black,

      appBar: AppBar(
        title: const Text(
          'Camera Preview',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [
          Expanded(
            child: Center(
              child: isLoading
                  ? const CircularProgressIndicator(
                      color: Colors.white,
                    )
                  : errorMessage != null ||
                          controller == null ||
                          !controller.value.isInitialized
                      ? Column(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.camera_alt_outlined,
                              color: Colors.white,
                              size: 55,
                            ),
                            const SizedBox(height: 15),
                            const Text(
                              'Kamera tidak tersedia',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 15),
                            ElevatedButton(
                              onPressed: initializeCamera,
                              child: const Text('Coba Lagi'),
                            ),
                          ],
                        )
                      : LayoutBuilder(
                          builder: (context, constraints) {
                            // Rasio preview 4:3
                            const double previewRatio = 4 / 3;

                            final double previewWidth =
                                constraints.maxWidth;

                            final double previewHeight =
                                previewWidth / previewRatio;

                            return Center(
                              child: SizedBox(
                                width: previewWidth,
                                height: previewHeight,
                                child: ClipRect(
                                  child: FittedBox(
                                    fit: BoxFit.cover,
                                    child: SizedBox(
                                      width: 400,
                                      height: 300,
                                      child: CameraPreview(
                                        controller,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
            ),
          ),

          // Tombol Switch Camera
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 24,
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed:
                    isLoading || widget.cameras.length < 2
                        ? null
                        : switchCamera,
                icon: const Icon(
                  Icons.flip_camera_android,
                ),
                label: const Text(
                  'Switch Camera',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
