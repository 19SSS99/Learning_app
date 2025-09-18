// ملف main.dart مع استدعاء ImportData واستيراد JSON
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'import_data.dart';
import 'app.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await ImportData.importSubjects();
  runApp(const MyApp());
}