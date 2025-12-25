import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

class LocaleController extends GetxController {
  final _box = Hive.box('settings');
  final _key = 'language_code';

  Locale get initLocale {
    final code = _box.get(_key, defaultValue: 'en');
    return Locale(code);
  }

  void changeLanguage(String languageCode) {
    _box.put(_key, languageCode);
    Get.updateLocale(Locale(languageCode));
  }
}
