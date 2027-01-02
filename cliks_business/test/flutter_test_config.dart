import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Global test configuration executed before each test file in `test/`.
///
/// Ensures the Flutter test binding is initialized before any plugin or
/// `TokenService` access and provides an in-memory platform-channel mock for
/// `flutter_secure_storage` so tests that do not inject a custom
/// `SecureKeyValueStore` do not fail with `MissingPluginException` or
/// `Binding has not yet been initialized`.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
  final Map<String, String> memoryStore = <String, String>{};

  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(channel, (MethodCall call) async {
        final args = (call.arguments as Map?)?.cast<Object?, Object?>() ?? const {};
        final key = args['key']?.toString();
        switch (call.method) {
          case 'read':
            return key == null ? null : memoryStore[key];
          case 'write':
            final value = args['value']?.toString();
            if (key != null) {
              if (value == null) {
                memoryStore.remove(key);
              } else {
                memoryStore[key] = value;
              }
            }
            return null;
          case 'delete':
            if (key != null) {
              memoryStore.remove(key);
            }
            return null;
          case 'deleteAll':
            memoryStore.clear();
            return null;
          case 'readAll':
            return Map<String, String>.from(memoryStore);
          case 'containsKey':
            return key != null && memoryStore.containsKey(key);
          default:
            return null;
        }
      });

  await testMain();
}
