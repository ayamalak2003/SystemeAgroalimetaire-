import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ManageAlertsPage extends StatefulWidget {
  const ManageAlertsPage({super.key});

  @override
  State<ManageAlertsPage> createState() => _ManageAlertsPageState();
}

class _ManageAlertsPageState extends State<ManageAlertsPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  Timer? _sensorTimer;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _startSensorSimulation(); // ➤ lancer la simulation automatique
  }

  @override
  void dispose() {
    _sensorTimer?.cancel();
    super.dispose();
  }

  // ---- Envoi d'une alerte manuelle ----
  Future<void> _sendAlert({String? title, String? message}) async {
    final t = title ?? _titleController.text;
    final m = message ?? _messageController.text;

    if (t.isEmpty || m.isEmpty) return;

    await FirebaseFirestore.instance.collection('alerts').add({
      'title': t,
      'message': m,
      'timestamp': FieldValue.serverTimestamp(),
    });

    if (title == null && message == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Alerte envoyée avec succès ✅')),
      );

      _titleController.clear();
      _messageController.clear();
    }
  }

  // ---- Simulation du capteur ----
  void _startSensorSimulation() {
    _sensorTimer = Timer.periodic(const Duration(seconds: 8), (timer) {
      double temperature = 20 + _random.nextDouble() * 30; // 20 à 50 °C
      double humidity = 30 + _random.nextDouble() * 70; // 30 à 100 %

      // Définir les seuils critiques
      if (temperature > 40) {
        _sendAlert(
          title: '🌡️ Température élevée détectée',
          message:
              'La température a atteint ${temperature.toStringAsFixed(1)}°C',
        );
      }

      if (humidity > 85) {
        _sendAlert(
          title: '💧 Humidité élevée détectée',
          message: 'Le taux d’humidité est de ${humidity.toStringAsFixed(1)}%',
        );
      }

      if (temperature < 25 && humidity < 40) {
        _sendAlert(
          title: '⚠️ Conditions sèches détectées',
          message:
              'Température: ${temperature.toStringAsFixed(1)}°C, Humidité: ${humidity.toStringAsFixed(1)}%',
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gérer les alertes")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              "🔔 Envoi manuel d'alerte",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: "Titre de l'alerte"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _messageController,
              maxLines: 3,
              decoration: const InputDecoration(labelText: "Message"),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _sendAlert,
              icon: const Icon(Icons.send),
              label: const Text("Envoyer l'alerte"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
            ),
            const Divider(height: 40),
            const Text(
              "🧾 Alertes récentes (manuel + capteurs)",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: FirebaseFirestore.instance
                    .collection('alerts')
                    .orderBy('timestamp', descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final alerts = snapshot.data!.docs;
                  if (alerts.isEmpty) {
                    return const Center(child: Text('Aucune alerte.'));
                  }
                  return ListView.builder(
                    itemCount: alerts.length,
                    itemBuilder: (context, index) {
                      final data = alerts[index].data();
                      final ts = data['timestamp'];
                      final date = ts != null
                          ? (ts as Timestamp)
                                .toDate()
                                .toLocal()
                                .toString()
                                .substring(0, 16)
                          : '';
                      return ListTile(
                        leading: const Icon(Icons.warning, color: Colors.red),
                        title: Text(data['title'] ?? ''),
                        subtitle: Text(data['message'] ?? ''),
                        trailing: Text(date),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
