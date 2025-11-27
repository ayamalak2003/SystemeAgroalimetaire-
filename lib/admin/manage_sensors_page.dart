// lib/admin/manage_sensors_page.dart
import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../services/firestore_service.dart';

class ManageSensorsPage extends StatefulWidget {
  const ManageSensorsPage({super.key});
  @override
  State<ManageSensorsPage> createState() => _ManageSensorsPageState();
}

class _ManageSensorsPageState extends State<ManageSensorsPage> {
  final _fs = FirestoreService();
  Timer? _timer;
  final Random _rnd = Random();
  bool _running = false;

  void _startSimulation() {
    if (_running) return;
    _running = true;
    _timer = Timer.periodic(const Duration(seconds: 5), (_) async {
      // simulate sensor values for a sample product id string (production: iterate products)
      final temp = 15 + _rnd.nextDouble() * 25; // 15..40
      final hum = 30 + _rnd.nextDouble() * 70; // 30..100

      // store in sensors collection (or update product doc)
      await _fs.addSensorData('simulated_product', {
        'temperature': temp,
        'humidity': hum,
      });

      // create alert if thresholds exceeded (example)
      if (temp > 35) {
        await _fs.createAlert(
          title: 'Température critique',
          message: 'Température $temp°C dépassée',
          productId: 'simulated_product',
          level: 'critical',
        );
      }
      if (hum < 35) {
        await _fs.createAlert(
          title: 'Humidité basse',
          message: 'Humidité $hum% trop basse',
          productId: 'simulated_product',
          level: 'warning',
        );
      }
    });
  }

  void _stopSimulation() {
    _timer?.cancel();
    _running = false;
  }

  @override
  void dispose() {
    _stopSimulation();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simulateur Capteurs')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: _startSimulation,
              child: const Text('Démarrer simulation'),
            ),
            ElevatedButton(
              onPressed: _stopSimulation,
              child: const Text('Arrêter simulation'),
            ),
            const SizedBox(height: 16),
            const Text(
              'Les alertes générées apparaîtront dans la collection "alerts".',
            ),
          ],
        ),
      ),
    );
  }
}
