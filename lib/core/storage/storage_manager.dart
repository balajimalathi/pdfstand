import 'package:shared_preferences/shared_preferences.dart';

/// [StorageManager] is used to handle the [FlutterSecureStorage]
/// In order to use [FlutterSecureStorage] we have to use like
///
/// ```dart
/// final FlutterSecureStorage prefs = await FlutterSecureStorage.getInstance();
/// await prefs.setInt('counter', 10);
/// ```
/// This can be annoying when we don't have to use await for the
/// methods, which use [FlutterSecureStorage]
///
/// By initialized the [StorageManager] in the [runApp] method,
/// we can avoid using async and we can use like,
///
/// ``` dart
/// int counter = LocalManger.instance.getString("counter");
/// ```
///
/// This method will be handy when we are implementing the encrypting and
/// decrypting the values, we are willing to save in the [FlutterSecureStorage]
///

final String retryCount = 'retryCount';
final String userToken = 'userToken';
final String refreshToken = 'refreshToken';

class StorageManager implements StorageInterface {
  static final StorageManager instance = StorageManager._init();

  SharedPreferences? _preferences;

  StorageManager._init() {
    SharedPreferences.getInstance().then((value) {
      _preferences = value;
    });
  }

  static preferencesInit() async {
    instance._preferences = await SharedPreferences.getInstance();
  }

  @override
  Future<T?> get<T>(String key) async {
    if (T == String) return _preferences?.getString(key) as T?;
    if (T == int) return _preferences?.getInt(key) as T?;
    if (T == bool) return _preferences?.getBool(key) as T?;
    if (T == double) return _preferences?.getDouble(key) as T?;
    if (T == List<String>) return _preferences?.getStringList(key) as T?;
    if (T == DateTime) {
      final str = _preferences?.getString(key);
      return str != null ? DateTime.parse(str) as T : null;
    }

    throw UnsupportedError("Type $T is not supported by SharedPreferences");
  }

  @override
  Future<void> set<T>(String key, T value) async {
    if (value is String) {
      await _preferences?.setString(key, value);
    } else if (value is int) {
      await _preferences?.setInt(key, value);
    } else if (value is bool) {
      await _preferences?.setBool(key, value);
    } else if (value is double) {
      await _preferences?.setDouble(key, value);
    } else if (value is List<String>) {
      await _preferences?.setStringList(key, value);
    } else if (value is DateTime) {
      await _preferences?.setString(key, value.toIso8601String());
    } else {
      throw UnsupportedError(
        "Type ${value.runtimeType} is not supported by SharedPreferences",
      );
    }
  }

  @override
  Future<bool> remove(String key) {
    // TODO: implement remove
    throw UnimplementedError();
  }

  @override
  Future<bool> has(String key) {
    // TODO: implement has
    throw UnimplementedError();
  }

  @override
  Future<void> clear() async {
    await _preferences?.clear();
  }
}

abstract class StorageInterface {
  Future<void> remove(String key);

  Future<T?> get<T>(String key);

  Future<void> set<T>(String key, T value);

  Future<void> clear();

  Future<bool> has(String key);
}
