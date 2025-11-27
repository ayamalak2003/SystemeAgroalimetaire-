import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _local =
      FlutterLocalNotificationsPlugin();
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _alertsSub;

  Future<void> init() async {
    // initialisation des notifications locales
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const iosSettings = DarwinInitializationSettings();
    await _local.initialize(
      const InitializationSettings(android: androidSettings, iOS: iosSettings),
      onDidReceiveNotificationResponse: (payload) {},
    );

    // Demande permission (iOS)
    NotificationSettings settings = await _fcm.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    // Récupère token (utile pour push serveur)
    final token = await _fcm.getToken();
    debugPrint('FCM token: $token');

    // Gérer messages foreground (FCM)
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final title = message.notification?.title ?? 'Alerte';
      final body = message.notification?.body ?? '';
      showLocalNotification(title, body);
    });

    // Écouter la collection 'alerts' dans Firestore pour les nouveaux documents
    _alertsSub = FirebaseFirestore.instance
        .collection('alerts')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .listen((snapshot) {
          if (snapshot.docChanges.isEmpty) return;
          for (final change in snapshot.docChanges) {
            if (change.type == DocumentChangeType.added) {
              final data = change.doc.data();
              if (data == null) continue;
              final title = data['title'] ?? 'Alerte système';
              final message = data['message'] ?? '';
              showLocalNotification(title, message);
            }
          }
        });
  }

  Future<void> showLocalNotification(String title, String body) async {
    const androidDetails = AndroidNotificationDetails(
      'alerts_channel',
      'Alertes Agricoles',
      channelDescription: 'Notifications d\'alerte envoyées par l\'admin',
      importance: Importance.max,
      priority: Priority.high,
    );
    const iOSDetails = DarwinNotificationDetails();
    const platform = NotificationDetails(
      android: androidDetails,
      iOS: iOSDetails,
    );
    await _local.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      platform,
    );
  }

  void dispose() {
    _alertsSub?.cancel();
  }
}
