import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  // Génère des valeurs aléatoires pour les capteurs
  Map<String, dynamic> _generateRandomSensorValues() {
    final rand = Random();
    return {
      'temperature': 15 + rand.nextInt(20), // entre 15 et 35
      'humidity': 40 + rand.nextInt(50), // entre 40 et 90
      'soil': 20 + rand.nextInt(60), // humidité du sol
    };
  }

  @override
  Widget build(BuildContext context) {
    final stream = FirebaseFirestore.instance
        .collection('alerts')
        .orderBy('timestamp', descending: true)
        .snapshots();

    return Scaffold(
      appBar: AppBar(title: const Text('Alertes des Capteurs')),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: stream,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snap.hasData || snap.data!.docs.isEmpty) {
            return const Center(child: Text('Aucune alerte détectée.'));
          }

          final docs = snap.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (_, i) {
              final data = docs[i].data();
              final ts = data['timestamp'];
              final time = ts != null
                  ? (ts as Timestamp).toDate().toLocal().toString().split(
                      '.',
                    )[0]
                  : '';

              // valeurs aléatoires pour simuler les capteurs
              final sensorData = _generateRandomSensorValues();

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 4,
                child: ListTile(
                  leading: const Icon(
                    Icons.warning,
                    color: Colors.red,
                    size: 35,
                  ),
                  title: Text(
                    data['title'] ?? 'Alerte inconnue',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(data['message'] ?? ''),
                      const SizedBox(height: 5),
                      Text('🪴 Produit : ${data['product'] ?? 'Non spécifié'}'),
                      Text('🌡️ Température : ${sensorData['temperature']}°C'),
                      Text('💧 Humidité : ${sensorData['humidity']}%'),
                      Text('🌱 Sol : ${sensorData['soil']}%'),
                      const SizedBox(height: 5),
                      Text(
                        '⏰ $time',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
