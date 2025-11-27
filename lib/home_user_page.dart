import 'package:agro/agro_main_page.dart';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'alert_page.dart';
import 'stat_page.dart';
import 'community_page.dart';

class HomeUserPage extends StatelessWidget {
  const HomeUserPage({super.key});

  @override
  Widget build(BuildContext context) {
    final demoProduct = {
      'name': 'Tomate Bio',
      'price': '200 DA / kg',
      'description': 'Tomates fraîches issues de l’agriculture durable',
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Espace Utilisateur",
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
          _buildUserCard(
            context,
            icon: FontAwesomeIcons.boxOpen,
            title: "Produits",
            color: Colors.green,
            page: AgroMainPage(),
          ),
          _buildUserCard(
            context,
            icon: FontAwesomeIcons.chartPie,
            title: "Entrepot",
            color: Colors.orange,
            page: const StatPage(),
          ),
          _buildUserCard(
            context,
            icon: FontAwesomeIcons.triangleExclamation,
            title: "Alertes",
            color: Colors.redAccent,
            page: const AlertsPage(),
          ),
          _buildUserCard(
            context,
            icon: FontAwesomeIcons.bell,
            title: "Notifications",
            color: Colors.purple,
            page: const CommunityPage(),
          ),
        ],
      ),
    );
  }

  Widget _buildUserCard(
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
