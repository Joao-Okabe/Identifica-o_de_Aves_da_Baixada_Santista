import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart' as foundation; // Para debugPrint
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:tflite_flutter/tflite_flutter.dart' as tfl;
import 'package:permission_handler/permission_handler.dart';

import 'package:identificao_de_aves/widgets/bottomNavigationBar.dart';

class Tensorflow extends StatefulWidget {
  const Tensorflow({Key? key}) : super(key: key);  // Adicionado key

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
      setState(() {
        _loading = false;
      });
    });
  }

  Future<void> loadModel() async {
    try {
      _interpreter = await tfl.Interpreter.fromAsset('assets/model_unquant.tflite');
      _labels = await loadLabels('assets/labels.txt');
    } catch (e) {
      foundation.debugPrint('Erro ao carregar o modelo: $e');  // Substituído print por debugPrint
    }
  }

  Future<List<String>> loadLabels(String path) async {
    return await rootBundle.loadString(path).then((String labelsString) {
      return labelsString.split('\n');
    });
  }

  Future<void> classifyImage(File image) async {
    if (_interpreter == null) {
      foundation.debugPrint('Modelo não carregado');
      setState(() {
        _loading = false;
        _outputs = [];
      });
      return;
    }

    try {
      img.Image? originalImage = img.decodeImage(await image.readAsBytes());
      if (originalImage == null) {
        foundation.debugPrint('Erro ao decodificar a imagem');
        setState(() {
          _loading = false;
          _outputs = [];
        });
        return;
      }

      img.Image resizedImage = img.copyResize(originalImage, width: 224, height: 224);
      Float32List input = imageToByteListFloat32(resizedImage, 224, 127.5, 127.5);
      // Removido reshape de input, pois não é necessário. Passe diretamente.
      var output = List.generate(1, (i) => List.filled(_labels!.length, 0.0));  // Corrigido para criar uma matriz 2D

      _interpreter!.run(input, output);

      int maxIndex = 0;
      for (int i = 1; i < output[0].length; i++) {
        if (output[0][i] > output[0][maxIndex]) {
          maxIndex = i;
        }
      }

      String predictedLabel = _labels![maxIndex];
      setState(() {
        _loading = false;
        _outputs = [predictedLabel];
      });
    } catch (e) {
      foundation.debugPrint('Erro ao classificar: $e');
      setState(() {
        _loading = false;
        _outputs = [];
      });
    }
  }

  Float32List imageToByteListFloat32(img.Image image, int imageSize, double imageMean, double imageStd) {
    var convertedBytes = Float32List(1 * imageSize * imageSize * 3);
    var buffer = Float32List.view(convertedBytes.buffer);
    int pixelIndex = 0;
    for (var i = 0; i < imageSize; i++) {
      for (var j = 0; j < imageSize; j++) {
        var pixel = image.getPixel(j, i);
        buffer[pixelIndex++] = (img.getRed(pixel) - imageMean) / imageStd;
        buffer[pixelIndex++] = (img.getGreen(pixel) - imageMean) / imageStd;
        buffer[pixelIndex++] = (img.getBlue(pixel) - imageMean) / imageStd;
      }
    }
    return buffer;
  }

  Future<void> pickImage() async {
    foundation.debugPrint('Botão clicado: Iniciando pickImage');
    var status = await Permission.storage.request();
    if (status.isGranted) {
      foundation.debugPrint('Permissão concedida');
      final pickedImage = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (pickedImage != null) {
        foundation.debugPrint('Imagem selecionada: ${pickedImage.path}');
        setState(() {
          _loading = true;
          _image = File(pickedImage.path);
        });
        classifyImage(_image!);
      } else {
        foundation.debugPrint('Nenhuma imagem selecionada');
        setState(() {
          _outputs = ['Nenhuma imagem selecionada'];
        });
      }
    } else {
      foundation.debugPrint('Permissão negada');
      if (status.isPermanentlyDenied) {
        foundation.debugPrint('Permissão permanentemente negada; abrindo configurações');
        await openAppSettings();  // Isso abre as configurações do app
      }
      setState(() {
        _outputs = ['Permissão negada. Por favor, ative no configurações.'];
      });
    }
  }

  @override
  void dispose() {
    _interpreter?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tensorflow Lite"),
        backgroundColor: Colors.green,
      ),
      body: Container(
        color: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _loading
                ? Center(child: CircularProgressIndicator())
                : Container(
              margin: EdgeInsets.all(20),
              child: Column(
                children: [
                  _image == null ? Container() : Image.file(_image!),
                  SizedBox(height: 20),
                  _image == null
                      ? Container()
                      : _outputs != null && _outputs.isNotEmpty
                      ? Text(
                    _outputs[0],
                    style: TextStyle(color: Colors.black, fontSize: 20),
                  )
                      : Text("Nenhuma saída detectada"),
                ],
              ),
            ),
            SizedBox(height: 20),
            FloatingActionButton(
              onPressed: pickImage,
              backgroundColor: Colors.green,
              child: Icon(Icons.add_a_photo, color: Colors.white),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavar(),
    );
  }
}