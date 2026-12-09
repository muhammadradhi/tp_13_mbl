import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseController {
  final CollectionReference<Map<String, dynamic>> _users =
      FirebaseFirestore.instance.collection('users');

  Stream<List<Map<String, dynamic>>> streamUsers() {
    return _users
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) {
              final data = doc.data();
              data['id'] = doc.id;
              return data;
            }).toList());
  }

  Future<bool> createUsers(String name, String description) async {
    try {
      await _users.add({
        'name': name,
        'description': description,
        'createdAt': FieldValue.serverTimestamp(),
      });
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateUsers(String id, String name, String description) async {
    try {
      await _users.doc(id).update({
        'name': name,
        'description': description,
        'updatedAt': FieldValue.serverTimestamp(),
      });
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteUsers(String id) async {
    try {
      await _users.doc(id).delete();
      return true;
    } catch (e) {
      return false;
    }
  }
}