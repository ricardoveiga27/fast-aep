import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyAD-2-3f2yDjIaKvsV3Ky4_q9M_3Kn5iLo",
            authDomain: "fastaep.firebaseapp.com",
            projectId: "fastaep",
            storageBucket: "fastaep.firebasestorage.app",
            messagingSenderId: "72895068380",
            appId: "1:72895068380:web:f5802ff76e80007fed9c19",
            measurementId: "G-WDFZQJ5Q4Y"));
  } else {
    await Firebase.initializeApp();
  }
}
