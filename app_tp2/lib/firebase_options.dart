import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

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
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDQVzHWxrMfHQJVpOTJhF7nQKL8mC9aBpE',
    appId: '1:123456789012:web:a1b2c3d4e5f6g7h8i9',
    messagingSenderId: '123456789012',
    projectId: 'app-tp2-banking',
    authDomain: 'app-tp2-banking.firebaseapp.com',
    storageBucket: 'app-tp2-banking.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDQVzHWxrMfHQJVpOTJhF7nQKL8mC9aBpE',
    appId: '1:123456789012:android:a1b2c3d4e5f6g7h8',
    messagingSenderId: '123456789012',
    projectId: 'app-tp2-banking',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDQVzHWxrMfHQJVpOTJhF7nQKL8mC9aBpE',
    appId: '1:123456789012:ios:a1b2c3d4e5f6g7h8',
    messagingSenderId: '123456789012',
    projectId: 'app-tp2-banking',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDQVzHWxrMfHQJVpOTJhF7nQKL8mC9aBpE',
    appId: '1:123456789012:macos:a1b2c3d4e5f6g7h8',
    messagingSenderId: '123456789012',
    projectId: 'app-tp2-banking',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDQVzHWxrMfHQJVpOTJhF7nQKL8mC9aBpE',
    appId: '1:123456789012:windows:a1b2c3d4e5f6g7h8',
    messagingSenderId: '123456789012',
    projectId: 'app-tp2-banking',
  );
}