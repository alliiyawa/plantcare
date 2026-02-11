import 'package:plantcare/screens/models/plant_item.dart';


class PlantsStore {
  static final List<PlantItem> plants = [];

  static void add(PlantItem plant) {
    plants.add(plant);
  }
  static void removeAt(int index) {
    plants.removeAt(index);
  }
}



