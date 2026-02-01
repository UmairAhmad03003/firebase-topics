import 'package:flutter/material.dart';
import 'package:my_persnol_app/firebase_options.dart';
import 'package:my_persnol_app/note_app/signin_screen.dart';
import 'package:my_persnol_app/storage_cloud/image_uploading_screen.dart';
import 'cloudinary_storage/image_save_in_database_screen.dart';
import 'firebase_topics/add_data.dart';
import 'firebase_topics/create_account_data.dart';
import 'firebase_topics/fetch_multi_snapshot_data.dart';
import 'firebase_topics/fetch_single_snapshot_data.dart';
import 'firebase_topics/delete_data.dart';
import 'firebase_topics/get_data.dart';
import 'firebase_topics/set_data.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_topics/update_data.dart';
import 'firebase_topics/verfiy_email_data.dart';
import 'note_app/home_screen.dart';
import 'note_app/note_Add_screen.dart';
import 'note_app/signup_Screen.dart';

void main() async {
  await WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: GetData(),
    );
  }
}

