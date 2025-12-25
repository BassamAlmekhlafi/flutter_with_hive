import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'models/task.dart';
import 'models/category.dart';
import 'helpera/themes.dart';
import 'helpera/translations.dart';
import 'helpera/routes.dart';
import 'helpera/app_pages.dart';
import 'controllers/theme_controller.dart';
import 'controllers/locale_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  // Register Adapters
  Hive.registerAdapter(CategoryAdapter());
  Hive.registerAdapter(TaskAdapter());

  await Hive.openBox('settings');
  await Hive.openBox<Category>('categories');
  await Hive.openBox<Task>('tasks');

  // Initialize Global Controllers
  Get.put(ThemeController());
  Get.put(LocaleController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    Get.find<ThemeController>();
    final localeController = Get.find<LocaleController>();

    return GetBuilder<ThemeController>(
      builder: (controller) => GetMaterialApp(
        title: 'Task Manager',
        debugShowCheckedModeBanner: false,
        theme: Themes.light,
        darkTheme: Themes.dark,
        themeMode: controller.theme,
        translations: AppTranslations(),
        locale: localeController.initLocale,
        fallbackLocale: const Locale('en', 'US'),
        initialRoute: Routes.HOME,
        getPages: AppPages.routes,
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en'), Locale('ar')],
      ),
    );
  }
}
