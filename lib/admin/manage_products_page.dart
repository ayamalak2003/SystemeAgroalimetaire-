// lib/admin/manage_products_page.dart
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // ✅ Ajouté ici
import '../services/firestore_service.dart';

class ManageProductsPage extends StatefulWidget {
  const ManageProductsPage({super.key});
  @override
  State<ManageProductsPage> createState() => _ManageProductsPageState();
}

class _ManageProductsPageState extends State<ManageProductsPage> {
  final _fs = FirestoreService();
  final _nameCtl = TextEditingController();
  final _catCtl = TextEditingController();
  final _imageCtl = TextEditingController();

  @override
  void dispose() {
    _nameCtl.dispose();
    _catCtl.dispose();
    _imageCtl.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    final name = _nameCtl.text.trim();
    final cat = _catCtl.text.trim();
    final img = _imageCtl.text.trim();
    if (name.isEmpty || cat.isEmpty) return;

    await _fs.addProduct({
      'name': name,
      'category': cat,
      'image': img,
      'createdAt': FieldValue.serverTimestamp(), // ✅ fonctionne maintenant
    });

    _nameCtl.clear();
    _catCtl.clear();
    _imageCtl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gérer Produits')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: _nameCtl,
              decoration: const InputDecoration(labelText: 'Nom'),
            ),
            TextField(
              controller: _catCtl,
              decoration: const InputDecoration(labelText: 'Catégorie'),
            ),
            TextField(
              controller: _imageCtl,
              decoration: const InputDecoration(labelText: 'URL image'),
            ),
            ElevatedButton(onPressed: _add, child: const Text('Ajouter')),
            const SizedBox(height: 12),
            Expanded(
              child: StreamBuilder(
                stream: _fs.streamProducts(),
                builder: (ctx, snap) {
                  if (!snap.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final docs = snap.data!.docs;
                  return ListView.builder(
                    itemCount: docs.length,
                    itemBuilder: (_, i) {
                      final d = docs[i];
                      return ListTile(
                        leading:
                            d.data()['image'] != null && d.data()['image'] != ''
                            ? Image.network(
                                d.data()['image'],
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                              )
                            : const Icon(Icons.image),
                        title: Text(d.data()['name'] ?? ''),
                        subtitle: Text(d.data()['category'] ?? ''),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _fs.deleteProduct(d.id),
                        ),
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
