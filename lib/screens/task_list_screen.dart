import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/task_controller.dart';
import '../controllers/category_controller.dart';
import '../helpera/routes.dart';
import '../widgets/add_task_dialog.dart';
import '../widgets/add_category_dialog.dart';

class TaskListScreen extends GetView<TaskController> {
  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure CategoryController is available
    final categoryController = Get.find<CategoryController>();

    return Scaffold(
      appBar: AppBar(
        title: Text('tasks'.tr),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.category_rounded),
            onPressed: () => Get.dialog(const AddCategoryDialog()),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Get.toNamed(Routes.SETTINGS),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Section
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: Column(
              children: [
                // Category Dropdown
                Obx(
                  () => DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: 'category'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                    ),
                    value: controller.selectedCategoryId.value,
                    items: [
                      DropdownMenuItem(value: null, child: Text('all'.tr)),
                      ...categoryController.categories.map(
                        (cat) => DropdownMenuItem(
                          value: cat.id,
                          child: Text(cat.name),
                        ),
                      ),
                    ],
                    onChanged: (val) => controller.filterByCategory(val),
                  ),
                ),
                const SizedBox(height: 16),
                // Stats Row
                Obx(() {
                  // We need to access these inside Obx to trigger rebuilds
                  final allCount = controller.allTasks.length;
                  final completedCount = controller.completedTasks.length;
                  final pendingCount = controller.pendingTasks.length;

                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem('all'.tr, allCount, Colors.blue),
                      _buildStatItem(
                        'completed'.tr,
                        completedCount,
                        Colors.green,
                      ),
                      _buildStatItem('pending'.tr, pendingCount, Colors.orange),
                    ],
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Task List
          Expanded(
            child: Obx(() {
              final tasks = controller.allTasks; // Get the filtered list

              if (tasks.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.check_circle_outline,
                        size: 64,
                        color: Colors.grey.withOpacity(0.5),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'no_tasks'.tr,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  final task = tasks[index];
                  // Inverse index to show newest first if desired, but default is fine
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                    child: ListTile(
                      leading: Transform.scale(
                        scale: 1.2,
                        child: Checkbox(
                          value: task.isCompleted,
                          onChanged: (_) => controller.toggleTaskStatus(task),
                          shape: const CircleBorder(),
                        ),
                      ),
                      title: Text(
                        task.title,
                        style: TextStyle(
                          decoration: task.isCompleted
                              ? TextDecoration.lineThrough
                              : null,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: task.description.isNotEmpty
                          ? Text(
                              task.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            )
                          : null,
                      trailing: IconButton(
                        icon: Icon(
                          Icons.delete_outline,
                          color: Colors.red[300],
                        ),
                        onPressed: () => controller.deleteTask(task),
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.dialog(const AddTaskDialog()),
        elevation: 4,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildStatItem(String label, int count, Color color) {
    return Column(
      children: [
        Text(
          count.toString(),
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
