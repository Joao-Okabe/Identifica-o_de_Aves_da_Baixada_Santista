import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image/image.dart' as img;
import 'package:permission_handler/permission_handler.dart';
import '../data/bird_result.dart';
import '../services/tensorflow_service.dart';
import '../widgets/image_result_overlay.dart';

class TensorflowScreen extends StatefulWidget {
  const TensorflowScreen({super.key});

  @override
  State<TensorflowScreen> createState() => _TensorflowScreenState();
}

class _TensorflowScreenState extends State<TensorflowScreen> {
  final ImageClassifier _classifier = ImageClassifier();
  File? _imageFile;
  BirdResult? _result;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _loadModel();
  }

  Future<void> _loadModel() async {
    setState(() => _loading = true);
    await _classifier.loadModel();
    setState(() => _loading = false);
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();

    var status = await Permission.photos.request();
    if (status.isDenied || status.isPermanentlyDenied) {
      await openAppSettings();
      return;
    }

    final picked = await picker.pickImage(source: source, imageQuality: 90);
    if (picked == null) return;

    final file = File(picked.path);
    final imageBytes = await file.readAsBytes();
    final decoded = img.decodeImage(imageBytes);

    if (decoded == null) return;

    setState(() {
      _imageFile = file;
      _loading = true;
    });

    final result = await _classifier.classifyImage(decoded);

    setState(() {
      _result = result;
      _loading = false;
    });
  }

  @override
  void dispose() {
    _classifier.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      color: colorScheme.surface,
      child: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Imagem (sem texto sobreposto)
              if (_imageFile != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.file(
                    _imageFile!,
                    width: double.infinity,
                    height: 300,
                    fit: BoxFit.cover,
                  ),
                )
              else
                Column(
                  children: [
                    Icon(Icons.image_search_rounded,
                        color: colorScheme.primary, size: 80),
                    const SizedBox(height: 12),
                    Text(
                      "Selecione ou tire uma foto para analisar",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: colorScheme.onSurface.withOpacity(0.8),
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),

              const SizedBox(height: 20),

              // Card de resultado (com confiança)
              if (_result != null)
                Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  color: colorScheme.surfaceContainerHighest,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _result!.label,
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "Confiança: ${(_result!.confidence * 100).toStringAsFixed(2)}%",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                            color: colorScheme.onSurface
                                .withOpacity(0.7),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _result!.description ??
                              "Nenhuma descrição disponível.",
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(
                            color: colorScheme.onSurface
                                .withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              const SizedBox(height: 30),

              // Botões
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FloatingActionButton.extended(
                    onPressed: () => _pickImage(ImageSource.gallery),
                    heroTag: 'gallery',
                    backgroundColor: colorScheme.primary,
                    icon: const Icon(Icons.photo_library),
                    label: const Text("Galeria"),
                  ),
                  const SizedBox(width: 16),
                  FloatingActionButton.extended(
                    onPressed: () => _pickImage(ImageSource.camera),
                    heroTag: 'camera',
                    backgroundColor: colorScheme.primary,
                    icon: const Icon(Icons.camera_alt),
                    label: const Text("Câmera"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}