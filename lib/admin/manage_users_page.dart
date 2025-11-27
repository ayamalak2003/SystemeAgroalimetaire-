// lib/admin/manage_users_page.dart
import 'package:flutter/material.dart';

class ManageUsersPage extends StatelessWidget {
  const ManageUsersPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Utilisateurs')),
      body: const Center(
        child: Text('Liste des utilisateurs (à connecter à Firestore).'),
      ),
    );
  }
}
