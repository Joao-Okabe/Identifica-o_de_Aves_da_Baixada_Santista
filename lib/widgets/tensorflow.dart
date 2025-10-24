import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/foundation.dart' as foundation;
import 'package:identificao_de_aves/widgets/drawer.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:tflite_flutter/tflite_flutter.dart' as tfl;
import 'package:permission_handler/permission_handler.dart';

class Tensorflow extends StatefulWidget {
  const Tensorflow({super.key});

  @override
  _TensorflowState createState() => _TensorflowState();
}

class _TensorflowState extends State<Tensorflow> {
  late List<dynamic> _outputs;
  File? _image;
  bool _loading = false;
  tfl.Interpreter? _interpreter;
  List<String>? _labels;

  @override
  void initState() {
    super.initState();
    _outputs = [];
    _loading = true;
    loadModel().then((_) {
      setState(() => _loading = false);
    });
  }

  // 🔹 Carrega modelo e labels manualmente da pasta assets
  Future<void> loadModel() async {
    try {
      final byteData = await rootBundle.load('assets/model_unquant.tflite');
      final buffer = byteData.buffer;

      _interpreter = await tfl.Interpreter.fromBuffer(
        buffer.asUint8List(byteData.offsetInBytes, byteData.lengthInBytes),
      );

      _labels = await loadLabels('assets/labels.txt');
      debugPrint('✅ Modelo e labels carregados com sucesso.');
    } catch (e) {
      debugPrint('❌ Erro ao carregar modelo: $e');
    }
  }

  // 🔹 Lê labels do arquivo
  Future<List<String>> loadLabels(String path) async {
    final raw = await rootBundle.loadString(path);
    return raw.split('\n').where((e) => e.trim().isNotEmpty).toList();
  }

  // 🔹 Classifica imagem usando o modelo carregado
  Future<void> classifyImage(File image) async {
    if (_interpreter == null) {
      foundation.debugPrint('Modelo não carregado.');
      return;
    }

    try {
      final bytes = await image.readAsBytes();
      final imageTemp = img.decodeImage(bytes);
      if (imageTemp == null) throw Exception("Erro ao decodificar imagem.");

      // Redimensionar para 224x224
      final resized = img.copyResize(imageTemp, width: 224, height: 224);

      // Converter para Float32 normalizado e ajustar formato [1, 224, 224, 3]
      final input = imageToByteListFloat32(resized).reshape([1, 224, 224, 3]);

      // Obter formato da saída do modelo
      var outputShape = _interpreter!.getOutputTensor(0).shape;
      var output = List.filled(outputShape.reduce((a, b) => a * b), 0.0).reshape([1, outputShape[1]]);

      _interpreter!.run(input, output);

      // Encontrar índice da maior probabilidade
      double maxProb = output[0][0];
      int maxIndex = 0;
      for (int i = 1; i < output[0].length; i++) {
        if (output[0][i] > maxProb) {
          maxProb = output[0][i];
          maxIndex = i;
        }
      }

      final result = "${_labels![maxIndex]} (${(maxProb * 100).toStringAsFixed(2)}%)";

      setState(() {
        _outputs = [result];
        _loading = false;
      });

      foundation.debugPrint("✅ Predição: $result");
    } catch (e) {
      foundation.debugPrint("❌ Erro ao classificar: $e");
      setState(() {
        _outputs = ["Erro ao classificar imagem."];
        _loading = false;
      });
    }
  }

  // 🔹 Converte imagem para Float32 normalizado
  Float32List imageToByteListFloat32(img.Image image) {
    const inputSize = 224;
    final convertedBytes = Float32List(inputSize * inputSize * 3);
    int pixelIndex = 0;

    for (int y = 0; y < inputSize; y++) {
      for (int x = 0; x < inputSize; x++) {
        final pixel = image.getPixel(x, y);
        convertedBytes[pixelIndex++] = img.getRed(pixel) / 255.0;
        convertedBytes[pixelIndex++] = img.getGreen(pixel) / 255.0;
        convertedBytes[pixelIndex++] = img.getBlue(pixel) / 255.0;
      }
    }

    return convertedBytes;
  }

  // 🔹 Escolher imagem da galeria
  Future<void> pickImage() async {
    var status = await Permission.photos.request();
    if (status.isDenied || status.isPermanentlyDenied) {
      status = await Permission.storage.request();
    }

    if (status.isGranted) {
      final pickedImage = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (pickedImage != null) {
        setState(() {
          _loading = true;
          _image = File(pickedImage.path);
        });
        await classifyImage(_image!);
      } else {
        setState(() => _outputs = ["Nenhuma imagem selecionada"]);
      }
    } else {
      if (status.isPermanentlyDenied) {
        await openAppSettings();
      }
      setState(() {
        _outputs = ["Permissão negada. Ative nas configurações."];
      });
    }
  }

  @override
  void dispose() {
    _interpreter?.close();
    super.dispose();
  }

  // 🔹 Interface
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MenuLateral(),
      appBar: AppBar(
        title: const Text("Identificação de Aves"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _loading
                ? const CircularProgressIndicator()
                : Column(
              children: [
                if (_image != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(_image!, height: 250),
                  ),
                const SizedBox(height: 20),
                if (_outputs.isNotEmpty)
                  Text(
                    _outputs[0],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  )
                else
                  const Text("Nenhuma saída detectada"),
              ],
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: pickImage,
              icon: const Icon(Icons.image),
              label: const Text("Escolher imagem"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}