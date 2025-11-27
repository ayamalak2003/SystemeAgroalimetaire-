import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'manage_alerts_page.dart';
import 'manage_users_page.dart';
import 'manage_products_page.dart';
import 'state_page.dart';
import 'admin_notifications_page.dart';

class AdminHomePage extends StatelessWidget {
  const AdminHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Admin Dashboard",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          _buildAdminCard(
            context,
            icon: FontAwesomeIcons.triangleExclamation,
            title: "Gérer les alertes",
            color: Colors.redAccent,
            page: const ManageAlertsPage(),
          ),
          _buildAdminCard(
            context,
            icon: FontAwesomeIcons.boxOpen,
            title: "Produits",
            color: Colors.green,
            page: const ManageProductsPage(),
          ),
          _buildAdminCard(
            context,
            icon: FontAwesomeIcons.users,
            title: "Utilisateurs",
            color: Colors.blueAccent,
            page: const ManageUsersPage(),
          ),
          _buildAdminCard(
            context,
            icon: FontAwesomeIcons.chartPie,
            title: "Statistiques",
            color: Colors.orange,
            page: const StatePage(),
          ),
          _buildAdminCard(
            context,
            icon: FontAwesomeIcons.bell,
            title: "Notifications",
            color: Colors.purple,
            page: const AdminNotificationsPage(),
          ),
        ],
      ),
    );
  }

  Widget _buildAdminCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Color color,
    required Widget page,
  }) {
    return InkWell(
      onTap: () =>
          Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 40),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
