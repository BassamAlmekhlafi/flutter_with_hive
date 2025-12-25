import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/task.dart';

class TaskController extends GetxController {
  late Box<Task> taskBox;
  final tasks = <Task>[].obs;

  // For filtering
  final selectedCategoryId = Rxn<String>();

  @override
  void onInit() {
    super.onInit();
    taskBox = Hive.box<Task>('tasks');
    tasks.assignAll(taskBox.values.toList());
  }

  Future<void> addTask({
    required String title,
    required String description,
    required String date,
    String? categoryId,
  }) async {
    final newTask = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      createdAt: date,
      categoryId: categoryId,
    );
    await taskBox.add(newTask);
    tasks.add(newTask);
  }

  Future<void> toggleTaskStatus(Task task) async {
    task.isCompleted = !task.isCompleted;
    await task.save();
    tasks.refresh();
  }

  Future<void> deleteTask(Task task) async {
    await task.delete();
    tasks.remove(task);
  }

  void filterByCategory(String? categoryId) {
    selectedCategoryId.value = categoryId;
    tasks.refresh();
  }

  // Getters for UI
  List<Task> get allTasks => _filterBySelection(tasks);
  List<Task> get completedTasks =>
      _filterBySelection(tasks.where((t) => t.isCompleted).toList());
  List<Task> get pendingTasks =>
      _filterBySelection(tasks.where((t) => !t.isCompleted).toList());

  List<Task> _filterBySelection(List<Task> list) {
    if (selectedCategoryId.value == null) return list;
    return list.where((t) => t.categoryId == selectedCategoryId.value).toList();
  }
}
