import 'package:flutter/foundation.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

class HiveManager {
  HiveManager._();

  static Future<void> init() async {
    await Hive.initFlutter();
  }

  static Future<void> openBox<E>({
    required String boxName,
    HiveCipher? encryptionCipher,
    KeyComparator? comparator,
    CompactionStrategy? compactionStrategy,
    bool crashRecovery = true,
    String? path,
    Uint8List? bytes,
    String? collection,
  }) async {
    await Hive.openBox<E>(
      boxName,
      path: path,
      encryptionCipher: encryptionCipher,
      crashRecovery: crashRecovery,
      bytes: bytes,
      collection: collection,
    );
  }

  static Box<E> getBox<E>({required String boxName}) {
    return Hive.box<E>(boxName);
  }

  static ValueListenable<Box<E>> listenable<E>({
    required String boxName,
    List<dynamic>? keys,
  }) {
    return Hive.box<E>(boxName).listenable(keys: keys);
  }

  static Future<void> close() async {
    await Hive.close();
  }

  static Future<void> closeBox({required String boxName}) async {
    await Hive.box(boxName).close();
  }

  static Future<void> deleteBox({required String boxName}) async {
    await Hive.deleteBoxFromDisk(boxName);
  }

  static Future<void> deleteFromDisk() async {
    await Hive.deleteFromDisk();
  }

  static List<int> generateSecureKey() {
    return Hive.generateSecureKey();
  }

  static bool isBoxOpen({required String boxName}) {
    return Hive.isBoxOpen(boxName);
  }

  static Future<bool> boxExists({required String boxName}) async {
    return Hive.boxExists(boxName);
  }

  static Future<void> clearBox({required String boxName}) async {
    await Hive.box(boxName).clear();
  }

  static Future<void> compactBox({required String boxName}) async {
    await Hive.box(boxName).compact();
  }
}
