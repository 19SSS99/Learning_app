import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:cloud_firestore/cloud_firestore.dart';

class ImportData {
  static Future<void> importSubjects() async {
    final String jsonString = await rootBundle.loadString('assets/subjects.json');
    final Map<String, dynamic> data = json.decode(jsonString);
    final subjects = data['subjects'] as Map<String, dynamic>;
    for (var subjectKey in subjects.keys) {
      final lessons = subjects[subjectKey]['lessons'] as Map<String, dynamic>;
      for (var lessonKey in lessons.keys) {
        final lesson = lessons[lessonKey];
        await FirebaseFirestore.instance
            .collection('subjects')
            .doc(subjectKey)
            .collection('lessons')
            .doc(lessonKey)
            .set({
          "title": lesson['title'],
          "questions": lesson['questions'],
        });
      }
    }
  }
}