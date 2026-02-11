import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'dart:math';
import 'package:plantcare/screens/models/plant_item.dart';

class AddPlantScreen extends StatefulWidget {
  const AddPlantScreen({super.key});

  @override
  State<AddPlantScreen> createState() => _AddPlantScreenState();
}

class _AddPlantScreenState extends State<AddPlantScreen> {
  File? _image;
  String? _name;
  String? _recomendations;
  String? _light;
  String? _temperature;

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: source);
    if (file != null) {
      setState(() => _image = File(file.path));
    }
  }

  Future<Map<String, dynamic>> recognizePlant(File image) async {
    await Future.delayed(const Duration(seconds: 2));
    final plants = [
      'Монстера',
      'Фикус',
      'Алоэ вера',
      'Спатифиллум',
      'Кактус',
      'Орхидея',
    ];

    final recomendations = [
      'Поливать раз в 5 дней',
      ' Поливать каждый день'
          ' Поливать через день',
      'Поливать раз в неделю',
    ];
    final light = [
      'Яркий рассеянный свет',
      ' Темный свет',
      'Уличный свет ',
      'Комнатный свет',
    ];
    final temperature = ['20-25°C ', '15-18°C', '22-27°C', '10-15°C'];

    return {
      'name': plants[Random().nextInt(plants.length)],
      'recomendations': recomendations[Random().nextInt(recomendations.length)],
      'light': light[Random().nextInt(light.length)],
      'temperature': temperature[Random().nextInt(temperature.length)],
    };
  }

  Future<void> _recognize() async {
    if (_image == null) return;

    final result = await recognizePlant(_image!);

    setState(() {
      _name = result['name'];
      _recomendations = result['recomendations'];
      _light = result['light'];
      _temperature = result['temperature'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Добавить растение')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => _pickImage(ImageSource.camera),
                  child: const Text('Камера'),
                ),
                ElevatedButton(
                  onPressed: () => _pickImage(ImageSource.gallery),
                  child: const Text('Галерея'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (_image != null) Image.file(_image!, height: 150),

            if (_image != null)
              ElevatedButton(
                onPressed: _recognize,
                child: const Text('Распознать растение'),
              ),
            if (_name != null) ...[
              const SizedBox(height: 10),
              Text(
                '$_name\n'
                'Полив: $_recomendations\n'
                'Свет: $_light\n'
                'Температура: $_temperature',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      final plant = PlantItem(
                        name: _name!,
                        recomendations: _recomendations!,
                        light: _light!,
                        temperature: _temperature!,
                        image: _image!,
                      );
                      Navigator.pop(context, plant);
                    },
                    child: const Text('Добавить'),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
