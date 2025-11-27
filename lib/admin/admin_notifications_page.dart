// lib/admin/admin_notifications_page.dart
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/firestore_service.dart';

class AdminNotificationsPage extends StatefulWidget {
  const AdminNotificationsPage({super.key});

  @override
  State<AdminNotificationsPage> createState() => _AdminNotificationsPageState();
}

class _AdminNotificationsPageState extends State<AdminNotificationsPage> {
  final _firestoreService = FirestoreService();
  final _titleController = TextEditingController();
  final _messageController = TextEditingController();
  String _selectedLevel = 'info';
  bool _isSending = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications / Alertes'),
        backgroundColor: Colors.green.shade700,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildSendCard(),
            const SizedBox(height: 20),
            const Divider(thickness: 1.5),
            const SizedBox(height: 10),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Historique des alertes",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(child: _buildAlertsList()),
          ],
        ),
      ),
    );
  }

  /// --- Section pour envoyer une alerte ---
  Widget _buildSendCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Nouvelle Alerte",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: "Titre",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _messageController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "Message",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: _selectedLevel,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Niveau de gravité',
              ),
              items: const [
                DropdownMenuItem(value: 'info', child: Text("ℹ️ Information")),
                DropdownMenuItem(
                  value: 'warning',
                  child: Text("⚠️ Avertissement"),
                ),
                DropdownMenuItem(value: 'danger', child: Text("🚨 Urgence")),
              ],
              onChanged: (val) => setState(() => _selectedLevel = val!),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: _isSending
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.send),
                label: Text(_isSending ? "Envoi en cours..." : "Envoyer"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade600,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: _isSending ? null : _sendAlert,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// --- Section liste des alertes déjà envoyées ---
  Widget _buildAlertsList() {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: _firestoreService.streamAlerts(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        final alerts = snapshot.data?.docs ?? [];
        if (alerts.isEmpty) {
          return const Center(child: Text("Aucune alerte envoyée."));
        }

        return ListView.builder(
          itemCount: alerts.length,
          itemBuilder: (context, index) {
            final data = alerts[index].data();
            final id = alerts[index].id;
            final title = data['title'] ?? 'Sans titre';
            final message = data['message'] ?? '';
            final timestamp = data['timestamp'] != null
                ? (data['timestamp'] as Timestamp).toDate().toString().split(
                    '.',
                  )[0]
                : '';
            final level = data['level'] ?? 'info';

            Color color = Colors.green;
            IconData icon = Icons.info;
            if (level == 'warning') {
              color = Colors.orange;
              icon = Icons.warning;
            } else if (level == 'danger') {
              color = Colors.red;
              icon = Icons.error;
            }

            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: color.withOpacity(0.2),
                  child: Icon(icon, color: color),
                ),
                title: Text(
                  title,
                  style: TextStyle(color: color, fontWeight: FontWeight.bold),
                ),
                subtitle: Text(message),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.grey),
                  onPressed: () => _deleteAlert(id),
                ),
              ),
            );
          },
        );
      },
    );
  }

  /// --- Envoi alerte Firestore ---
  Future<void> _sendAlert() async {
    final title = _titleController.text.trim();
    final msg = _messageController.text.trim();

    if (title.isEmpty || msg.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez remplir tous les champs")),
      );
      return;
    }

    setState(() => _isSending = true);

    try {
      await _firestoreService.createAlert(
        title: title,
        message: msg,
        level: _selectedLevel,
      );
      _titleController.clear();
      _messageController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Alerte envoyée avec succès ✅")),
      );
    } catch (e) {
      debugPrint('Erreur envoi alerte: $e');
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Erreur lors de l'envoi")));
    } finally {
      setState(() => _isSending = false);
    }
  }

  Future<void> _deleteAlert(String id) async {
    try {
      await FirebaseFirestore.instance.collection('alerts').doc(id).delete();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Alerte supprimée ✅")));
    } catch (e) {
      debugPrint('Erreur suppression: $e');
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Erreur suppression ❌")));
    }
  }
}
