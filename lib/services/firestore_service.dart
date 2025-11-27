import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// 🟥 AJOUTER UNE ALERTE
  Future<DocumentReference<Map<String, dynamic>>> createAlert({
    required String title,
    required String message,
    String? productId,
    String? level,
  }) async {
    return await _db.collection('alerts').add({
      'title': title,
      'message': message,
      'productId': productId ?? '',
      'level': level ?? 'info',
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  /// 🟨 LIRE LES ALERTES EN TEMPS RÉEL
  Stream<QuerySnapshot<Map<String, dynamic>>> streamAlerts() {
    return _db
        .collection('alerts')
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  /// 🟩 AJOUTER UN PRODUIT
  Future<DocumentReference<Map<String, dynamic>>> addProduct(
    Map<String, dynamic> data,
  ) async {
    return await _db.collection('products').add({
      ...data,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// 🟦 LIRE LES PRODUITS
  Stream<QuerySnapshot<Map<String, dynamic>>> streamProducts() {
    return _db
        .collection('products')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  /// 🟧 METTRE À JOUR UN PRODUIT
  Future<void> updateProduct(String id, Map<String, dynamic> data) async {
    await _db.collection('products').doc(id).update(data);
  }

  /// 🟫 SUPPRIMER UN PRODUIT
  Future<void> deleteProduct(String id) async {
    await _db.collection('products').doc(id).delete();
  }

  /// 🌡️ AJOUTER DES DONNÉES DE CAPTEUR
  Future<DocumentReference<Map<String, dynamic>>> addSensorData(
    String productId,
    Map<String, dynamic> data,
  ) async {
    return await _db.collection('sensors').add({
      ...data,
      'productId': productId,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}
