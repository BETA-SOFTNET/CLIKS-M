import 'dart:js_interop';

@JS('window.localStorage.getItem')
external JSString? _getItem(JSString key);

@JS('window.localStorage.setItem')
external void _setItem(JSString key, JSString value);

Future<String?> loadMyPlansJson(String key) async {
  try {
    return _getItem(key.toJS)?.toDart;
  } catch (_) {
    return null;
  }
}

Future<void> saveMyPlansJson(String key, String value) async {
  try {
    _setItem(key.toJS, value.toJS);
  } catch (_) {}
}
