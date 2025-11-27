import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final databaseRef = FirebaseDatabase.instance.ref('capteurs');

  bool isStopped = false;
  double temperature = 0;
  double humidity = 0;
  Timer? simulationTimer;

  @override
  void initState() {
    super.initState();
    listenToSensorData();
    startSimulation();
  }

  void startSimulation() {
    simulationTimer = Timer.periodic(Duration(seconds: 3), (timer) {
      if (!isStopped) {
        double newTemp = 20 + Random().nextDouble() * 20;
        double newHum = 40 + Random().nextDouble() * 60;
        databaseRef.set({'temperature': newTemp, 'humidity': newHum});
      }
    });
  }

  void listenToSensorData() {
    databaseRef.onValue.listen((event) {
      if (event.snapshot.value != null && !isStopped) {
        final data = Map<String, dynamic>.from(event.snapshot.value as Map);
        setState(() {
          temperature = (data['temperature'] ?? 0).toDouble();
          humidity = (data['humidity'] ?? 0).toDouble();
        });
      }
    });
  }

  void stopReading() {
    setState(() {
      isStopped = true;
    });
  }

  void resumeReading() {
    setState(() {
      isStopped = false;
    });
  }

  Color getColorForTemperature() {
    if (temperature > 30) return Colors.red;
    return Colors.green;
  }

  Color getColorForHumidity() {
    if (humidity > 80) return Colors.red;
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
        title: Text('Systeme agroalimentaire'),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Température :',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              '${temperature.toStringAsFixed(1)} °C',
              style: TextStyle(fontSize: 40, color: getColorForTemperature()),
            ),

            SizedBox(height: 20),

            Text(
              'Humidité :',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              '${humidity.toStringAsFixed(1)} %',
              style: TextStyle(fontSize: 40, color: getColorForHumidity()),
            ),

            SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: stopReading,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: Text('Arrêter'),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: resumeReading,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  child: Text('Reprendre'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
