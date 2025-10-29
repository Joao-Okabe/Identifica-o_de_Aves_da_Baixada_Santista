import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart' as tfl;
import '../data/bird_result.dart';

class ImageClassifier {
  tfl.Interpreter? _interpreter;
  List<String>? _labels;
  Map<String, String>? _descriptions;

  Future<void> loadModel() async {
    try {
      _interpreter = await tfl.Interpreter.fromAsset('assets/model_unquant.tflite');
      final labelsString = await rootBundle.loadString('assets/labels.txt');
      _labels = labelsString.split('\n').where((e) => e.trim().isNotEmpty).toList();

      final descData = await rootBundle.loadString('assets/bird_descriptions.json');
      _descriptions = Map<String, String>.from(json.decode(descData));

      print('✅ Modelo, labels e descrições carregados com sucesso!');
    } catch (e) {
      throw Exception('Erro ao carregar modelo: $e');
    }
  }

  Float32List _imageToByteListFloat32(img.Image image, int inputSize) {
    final buffer = Float32List(inputSize * inputSize * 3);
    int pixelIndex = 0;

    for (int y = 0; y < inputSize; y++) {
      for (int x = 0; x < inputSize; x++) {
        final pixel = image.getPixel(x, y);
        buffer[pixelIndex++] = (img.getRed(pixel) / 255.0);
        buffer[pixelIndex++] = (img.getGreen(pixel) / 255.0);
        buffer[pixelIndex++] = (img.getBlue(pixel) / 255.0);
      }
    }

    return buffer;
  }


  Future<BirdResult> classifyImage(img.Image image) async {
    if (_interpreter == null || _labels == null) {
      throw Exception('Modelo não carregado.');
    }

    final inputSize = 224;
    final resized = img.copyResize(image, width: inputSize, height: inputSize);
    final input = _imageToByteListFloat32(resized, inputSize)
        .reshape([1, inputSize, inputSize, 3]);

    final output = List.generate(1, (i) => List.filled(_labels!.length, 0.0));
    _interpreter!.run(input, output);

    int maxIndex = 0;
    for (int i = 1; i < output[0].length; i++) {
      if (output[0][i] > output[0][maxIndex]) {
        maxIndex = i;
      }
    }

    final label = _labels![maxIndex];
    final confidence = output[0][maxIndex];

    final normalizedLabel = label.trim().toLowerCase();
    final matchingKey = _descriptions!.keys.firstWhere(
          (key) => key.trim().toLowerCase() == normalizedLabel,
      orElse: () => '',
    );

    final description = matchingKey.isNotEmpty
        ? _descriptions![matchingKey]!
        : 'Informações não disponíveis para esta ave.';


    return BirdResult(
      label: label,
      confidence: confidence,
      description: description,
    );
  }

  void close() {
    _interpreter?.close();
  }
}