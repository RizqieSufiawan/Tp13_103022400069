import 'package:cloud_firestore/cloud_firestore.dart';

class UserController {
  final CollectionReference<Map<String, dynamic>> _users =
      FirebaseFirestore.instance.collection('users');

  /// READ: ambil semua data users secara real-time
  Stream<QuerySnapshot<Map<String, dynamic>>> streamUsers() {
    return _users.orderBy('createdAt', descending: true).snapshots();
  }

  /// CREATE: tambah data user ke Firestore
  Future<void> createUsers({
    required String name,
    required String description,
  }) {
    return _users.add({
      'name': name,
      'description': description,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }
}