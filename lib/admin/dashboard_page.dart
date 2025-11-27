// lib/admin/dashboard_page.dart
import 'package:flutter/material.dart';
import 'manage_products_page.dart';
import 'manage_sensors_page.dart';
import 'manage_alerts_page.dart';
import 'manage_users_page.dart';
import 'settings_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            _tile(
              context,
              'Produits',
              Icons.inventory,
              Colors.green,
              ManageProductsPage(),
            ),
            _tile(
              context,
              'Capteurs',
              Icons.sensors,
              Colors.orange,
              ManageSensorsPage(),
            ),
            _tile(
              context,
              'Alertes',
              Icons.warning,
              Colors.red,
              ManageAlertsPage(),
            ),
            _tile(
              context,
              'Utilisateurs',
              Icons.people,
              Colors.blue,
              ManageUsersPage(),
            ),
            _tile(
              context,
              'Paramètres',
              Icons.settings,
              Colors.grey,
              SettingsPage(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tile(
    BuildContext c,
    String title,
    IconData icon,
    Color color,
    Widget page,
  ) {
    return GestureDetector(
      onTap: () => Navigator.push(c, MaterialPageRoute(builder: (_) => page)),
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 42, color: color),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(fontWeight: FontWeight.bold, color: color),
            ),
          ],
        ),
      ),
    );
  }
}
