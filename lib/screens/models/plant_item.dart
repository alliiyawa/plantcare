import 'dart:io';

class PlantItem {
  final String name;
  final String recomendations;
  final String light;
  final String temperature;
  final File image;

 PlantItem({
  required this.name,
  required this.recomendations,
  required this.light,
  required this.temperature,
  required this.image
 });
}
