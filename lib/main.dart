import 'package:agro/Welcome_page.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'home_user_page.dart';
import 'admin/admin_home_page.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await NotificationService().init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AgroSmart',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),

      // 🔹 Utilise uniquement la page principale (sans route '/')
      home: const WelcomePage(),

      // 🔹 Autres routes
      routes: {
        '/users': (context) => const HomeUserPage(),
        '/admin': (context) => const AdminHomePage(),
      },
    );
  }
}
