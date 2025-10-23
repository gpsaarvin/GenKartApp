import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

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
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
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
    apiKey: 'AIzaSyBToEeR78dikxJQxZVRImnpit5ktrz6tlo',
    appId: '1:696302730793:web:85cc06eef65b1d4bd96638',
    messagingSenderId: '696302730793',
    projectId: 'genkart-app',
    authDomain: 'genkart-app.firebaseapp.com',
    storageBucket: 'genkart-app.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBToEeR78dikxJQxZVRImnpit5ktrz6tlo',
    appId: '1:696302730793:android:85cc06eef65b1d4bd96638',
    messagingSenderId: '696302730793',
    projectId: 'genkart-app',
    storageBucket: 'genkart-app.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBToEeR78dikxJQxZVRImnpit5ktrz6tlo',
    appId: '1:696302730793:ios:85cc06eef65b1d4bd96638',
    messagingSenderId: '696302730793',
    projectId: 'genkart-app',
    storageBucket: 'genkart-app.firebasestorage.app',
    iosBundleId: 'com.genkart.store',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyBToEeR78dikxJQxZVRImnpit5ktrz6tlo',
    appId: '1:696302730793:macos:85cc06eef65b1d4bd96638',
    messagingSenderId: '696302730793',
    projectId: 'genkart-app',
    storageBucket: 'genkart-app.firebasestorage.app',
    iosBundleId: 'com.genkart.store',
  );
}
