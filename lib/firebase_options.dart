// File manually synchronized for Flutter Web/Android.
// ignore_for_file: type=lint
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  // FIXED: Your web configuration now matches index.html exactly
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCdNIrlOgJicrsLTUplHWijOBNu8OwhzRo',
    appId: '1:935921396808:web:c59883db62b30d557bfc7d',
    messagingSenderId: '935921396808',
    projectId: 'tamil-8d17f',
    authDomain: 'tamil-8d17f.firebaseapp.com',
    storageBucket: 'tamil-8d17f.firebasestorage.app',
    measurementId: 'G-GCDBCPR6DS',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyA2VYcLE744hAC1dFH095DcO_TO6LvPyHA',
    appId: '1:935921396808:android:73386fce099627a07bfc7d',
    messagingSenderId: '935921396808',
    projectId: 'tamil-8d17f',
    storageBucket: 'tamil-8d17f.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyA3OlvdOqRBRyy-kM-PeW3ozfeoHUgg6bY',
    appId: '1:935921396808:ios:ed397df016d8f2987bfc7d',
    messagingSenderId: '935921396808',
    projectId: 'tamil-8d17f',
    storageBucket: 'tamil-8d17f.firebasestorage.app',
    iosBundleId: 'com.example.mydemoApp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyA3OlvdOqRBRyy-kM-PeW3ozfeoHUgg6bY',
    appId: '1:935921396808:ios:ed397df016d8f2987bfc7d',
    messagingSenderId: '935921396808',
    projectId: 'tamil-8d17f',
    storageBucket: 'tamil-8d17f.firebasestorage.app',
    iosBundleId: 'com.example.mydemoApp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyCdNIrlOgJicrsLTUplHWijOBNu8OwhzRo',
    appId: '1:935921396808:web:ac0d5127d5f695387bfc7d',
    messagingSenderId: '935921396808',
    projectId: 'tamil-8d17f',
    authDomain: 'tamil-8d17f.firebaseapp.com',
    storageBucket: 'tamil-8d17f.firebasestorage.app',
    measurementId: 'G-J9M085T270',
  );
}
