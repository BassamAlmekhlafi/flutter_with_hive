import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/category.dart';

class CategoryController extends GetxController {
  late Box<Category> categoryBox;
  final categories = <Category>[].obs;

  @override
  void onInit() {
    super.onInit();
    categoryBox = Hive.box<Category>('categories');
    categories.assignAll(categoryBox.values.toList());
  }

  Future<String> addCategory(String name, int colorValue) async {
    final newCategory = Category(
      id: DateTime.now().millisecondsSinceEpoch.toString(), // Simple ID
      name: name,
      colorValue: colorValue,
    );
    await categoryBox.add(newCategory);
    categories.add(newCategory);
    return newCategory.id;
  }

  Future<void> deleteCategory(Category category) async {
    await category.delete();
    categories.remove(category);
  }
}
