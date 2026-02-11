import 'package:flutter/material.dart';
import 'package:plantcare/screens/add_plant_screen.dart';
import 'package:plantcare/screens/models/plants_store.dart';
import 'package:plantcare/screens/models/plant_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final plants = PlantsStore.plants;

    return Scaffold(
      appBar: AppBar(title: const Text('Мои растения')),
      body: plants.isEmpty
          ? const Center(child: Text('Нет растений.Добавьте первое!'))
          : ListView.builder(
              itemCount: plants.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Image.file(
                    plants[index].image,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                  title: Text(plants[index].name),
                  subtitle: Text(
                    'Полив: ${plants[index].recomendations}\n'
                    'Свет: ${plants[index].light}\n'
                    'Темп: ${plants[index].temperature}',
                  ),
                  trailing: IconButton(onPressed: 
                  () {
                    setState(() {
                      PlantsStore.removeAt(index);
                    });
                  }, icon: const Icon(Icons.delete, color: Colors.red,))
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final plant = await Navigator.push<PlantItem>(
            context,
            MaterialPageRoute(builder: (_) => AddPlantScreen()),
          );

          if (plant == null) return;

          setState(() {
            PlantsStore.add(plant);
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
