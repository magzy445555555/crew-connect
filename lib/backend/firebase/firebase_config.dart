import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyC4Dw0-4N7rZmPYJP_qhOvS6Q4DC_Ibxvs",
            authDomain: "crew-connect-peatxu.firebaseapp.com",
            projectId: "crew-connect-peatxu",
            storageBucket: "crew-connect-peatxu.firebasestorage.app",
            messagingSenderId: "46934823284",
            appId: "1:46934823284:web:409a9075733e25971d5c21",
            measurementId: "G-3VLND70MB7"));
  } else {
    await Firebase.initializeApp();
  }
}
