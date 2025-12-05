import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sign_language_hijaiyah/shared/theme.dart';
import 'package:ultralytics_yolo/yolo.dart';
import 'package:ultralytics_yolo/utils/map_converter.dart';
import 'package:ultralytics_yolo/utils/error_handler.dart';
import '../../services/model_manager.dart';
import '../../models/models.dart';

class ImageScreen extends StatefulWidget {
  const ImageScreen({super.key});

  @override
  State<ImageScreen> createState() => _ImageScreenState();
}

class _ImageScreenState extends State<ImageScreen> {
  final _picker = ImagePicker();
  List<Map<String, dynamic>> _detections = [];
  Uint8List? _imageBytes;
  Uint8List? _annotatedImage;
  late YOLO _yolo;
  String? _modelPath;
  bool _isModelReady = false;
  late final ModelManager _modelManager;

  @override
  void initState() {
    super.initState();
    _modelManager = ModelManager();
    _initializeYOLO();
  }

  /// Initializes the YOLO model for inference
  Future<void> _initializeYOLO() async {
    _modelPath = await _modelManager.getModelPath(ModelType.detect);
    if (_modelPath == null) return;
    _yolo = YOLO(modelPath: _modelPath!, task: YOLOTask.detect);
    try {
      await _yolo.loadModel();
      if (mounted) setState(() => _isModelReady = true);
    } catch (e) {
      if (mounted) {
        final error = YOLOErrorHandler.handleError(
          e,
          'Gagal memuat model $_modelPath untuk tugas ${YOLOTask.detect.name}',
        );
        _showSnackBar('Error loading model: ${error.message}');
      }
    }
  }

  /// Picks an image from the gallery and runs inference
  Future<void> _pickAndPredict() async {
    if (!_isModelReady) {
      return _showSnackBar('Model sedang dimuat, harap tunggu...');
    }
    final file = await _picker.pickImage(source: ImageSource.gallery);
    if (file == null) return;
    final bytes = await file.readAsBytes();
    final result = await _yolo.predict(bytes);
    if (mounted) {
      setState(() {
        _detections = result['boxes'] is List
            ? MapConverter.convertBoxesList(result['boxes'] as List)
            : [];
        _annotatedImage = result['annotatedImage'] as Uint8List?;
        _imageBytes = bytes;
      });
    }
  }

  String getHijaiyahImage(String label) {
    return "assets/hijaiyah/$label.png";
  }

  void _showSnackBar(String msg) => mounted
      ? ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)))
      : null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: AppBar(
        title: const Text('Image Deteksi'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          if (!_isModelReady)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(width: 10),
                  Text(
                    Platform.isIOS
                        ? "Mempersiapkan model lokal..."
                        : "Model loading...",
                  ),
                ],
              ),
            ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  if (_annotatedImage != null || _imageBytes != null)
                    GestureDetector(
                      onTap: () {
                        _pickAndPredict();
                      },
                      child: Container(
                        color: Color(0xFF2196F3),
                        height: 300,
                        width: double.infinity,
                        child: Image.memory(_annotatedImage ?? _imageBytes!),
                      ),
                    ),

                  if (_annotatedImage == null || _imageBytes == null)
                    GestureDetector(
                      onTap: () {
                        _pickAndPredict();
                      },
                      child: SizedBox(
                        height: 200,
                        width: double.infinity,
                        child: Image.asset("assets/default.png"),
                      ),
                    ),

                  const SizedBox(height: 10),

                  Text(
                    'Tekan area gambar untuk memasukan\ngambar bahasa iyarat',
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 20),

                  _detections.isNotEmpty
                      ? Image.asset(
                          getHijaiyahImage(
                            _detections.first['class'].toString(),
                          ),
                          cacheWidth: 200,
                        )
                      : Container(),

                  const SizedBox(height: 25),

                  Container(
                    alignment: Alignment.center,
                    color: Color(0xFF1976D2),
                    width: double.infinity,
                    child: Text(
                      _detections.isNotEmpty
                          ? _detections.first['class'].toString()
                          : '-',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: whiteColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
