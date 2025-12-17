import 'package:cloud_firestore/cloud_firestore.dart';

class Note {
  String? id;
  String title;
  String text;
  String date;

  Note({
    this.id,
    required this.title,
    required this.text,
    required this.date,
  });

  factory Note.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Note(
      id: doc.id,
      title: data['title'],
      text: data['text'],
      date: data['date'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'text': text,
      'date': date,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}
