import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/note_model.dart';

class NoteController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final noteList = <Note>[].obs;

  String get _uid => _auth.currentUser!.uid;

  @override
  void onReady() {
    _listenNotes();
    super.onReady();
  }

  void _listenNotes() {
    _firestore
        .collection('users')
        .doc(_uid)
        .collection('notes')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .listen((snapshot) {
      noteList.assignAll(
        snapshot.docs.map((doc) => Note.fromFirestore(doc)).toList(),
      );
    });
  }

  Future<void> addNote({required Note note}) async {
    await _firestore
        .collection('users')
        .doc(_uid)
        .collection('notes')
        .add(note.toFirestore());
  }

  Future<void> deleteNote({required Note note}) async {
    await _firestore
        .collection('users')
        .doc(_uid)
        .collection('notes')
        .doc(note.id)
        .delete();
  }

  Future<void> updateNote({required Note note}) async {
    await _firestore
        .collection('users')
        .doc(_uid)
        .collection('notes')
        .doc(note.id)
        .update({
      'title': note.title,
      'text': note.text,
      'date': note.date,
    });
  }
}
