import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class Entrepot {
  final String id;
  final String name;
  final String wilaya;
  double temperature;
  double humidity;

  Entrepot({
    required this.id,
    required this.name,
    required this.wilaya,
    this.temperature = 0,
    this.humidity = 0,
  });
}

class StatPage extends StatefulWidget {
  const StatPage({super.key});

  @override
  State<StatPage> createState() => _StatPageState();
}

class _StatPageState extends State<StatPage> {
  Timer? simulationTimer;
  List<Entrepot> entrepots = [];

  @override
  void initState() {
    super.initState();
    initializeEntrepots();
    startSimulation();
  }

  void initializeEntrepots() {
    entrepots = [
      Entrepot(id: '1', name: 'Entrepôt Central', wilaya: 'Alger'),
      Entrepot(id: '2', name: 'Entrepôt Nord', wilaya: 'Oran'),
      Entrepot(id: '3', name: 'Entrepôt Est', wilaya: 'Constantine'),
      Entrepot(id: '4', name: 'Entrepôt Sud', wilaya: 'Ouargla'),
      Entrepot(id: '5', name: 'Entrepôt Ouest', wilaya: 'Tlemcen'),
    ];
  }

  void startSimulation() {
    simulationTimer = Timer.periodic(Duration(seconds: 3), (timer) {
      setState(() {
        for (var entrepot in entrepots) {
          entrepot.temperature = 20 + Random().nextDouble() * 20; // 20 à 40°C
          entrepot.humidity = 40 + Random().nextDouble() * 60; // 40 à 100%
        }
      });
    });
  }

  Color getColorForTemperature(double temp) {
    if (temp > 30) return Colors.red;
    return Colors.green;
  }

  Color getColorForHumidity(double hum) {
    if (hum > 80) return Colors.red;
    return Colors.blue;
  }

  @override
  void dispose() {
    simulationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Liste des Entrepôts"),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: entrepots.length,
        itemBuilder: (context, index) {
          final entrepot = entrepots[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        entrepot.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          entrepot.wilaya,
                          style: TextStyle(
                            color: Colors.green.shade800,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: getColorForTemperature(
                              entrepot.temperature,
                            ).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: getColorForTemperature(
                                entrepot.temperature,
                              ),
                              width: 2,
                            ),
                          ),
                          child: Column(
                            children: [
                              Icon(
                                Icons.thermostat,
                                color: getColorForTemperature(
                                  entrepot.temperature,
                                ),
                                size: 30,
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Température',
                                style: TextStyle(fontSize: 14),
                              ),
                              Text(
                                '${entrepot.temperature.toStringAsFixed(1)}°C',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: getColorForTemperature(
                                    entrepot.temperature,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: getColorForHumidity(
                              entrepot.humidity,
                            ).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: getColorForHumidity(entrepot.humidity),
                              width: 2,
                            ),
                          ),
                          child: Column(
                            children: [
                              Icon(
                                Icons.water_drop,
                                color: getColorForHumidity(entrepot.humidity),
                                size: 30,
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Humidité',
                                style: TextStyle(fontSize: 14),
                              ),
                              Text(
                                '${entrepot.humidity.toStringAsFixed(1)}%',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: getColorForHumidity(entrepot.humidity),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
