import 'package:get/get.dart';
import '../helpera/routes.dart';
import '../screens/task_list_screen.dart';
import '../screens/settings_screen.dart';
import '../controllers/task_controller.dart';
import '../controllers/category_controller.dart';

class AppPages {
  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: Routes.HOME,
      page: () => const TaskListScreen(),
      binding: BindingsBuilder(() {
        Get.put(TaskController());
        Get.put(CategoryController());
      }),
    ),
    GetPage(name: Routes.SETTINGS, page: () => const SettingsScreen()),
  ];
}
