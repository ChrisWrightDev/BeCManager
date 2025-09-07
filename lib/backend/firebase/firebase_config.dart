import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyAczE3iV49XBhZqZ-zcWNW4QAKr-3YRsyI",
            authDomain: "blue-eyed-clowns-manage-as6bea.firebaseapp.com",
            projectId: "blue-eyed-clowns-manage-as6bea",
            storageBucket: "blue-eyed-clowns-manage-as6bea.firebasestorage.app",
            messagingSenderId: "812053697290",
            appId: "1:812053697290:web:bf24e87c3709f3ed4ce0f3"));
  } else {
    await Firebase.initializeApp();
  }
}
