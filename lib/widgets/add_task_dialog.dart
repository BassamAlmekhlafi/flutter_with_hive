import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/task_controller.dart';
import '../controllers/category_controller.dart';
import 'add_category_dialog.dart';

class AddTaskDialog extends StatefulWidget {
  const AddTaskDialog({super.key});

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final TaskController taskController = Get.find<TaskController>();
  final CategoryController categoryController = Get.find<CategoryController>();
  String? _selectedCategory;

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('add_task'.tr),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'title'.tr,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _descController,
              decoration: InputDecoration(
                labelText: 'description'.tr,
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 10),
            Obx(
              () => DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: 'category'.tr,
                  border: OutlineInputBorder(),
                ),
                value: _selectedCategory,
                items: [
                  DropdownMenuItem<String>(
                    value: 'add_new',
                    child: Row(
                      children: [
                        Icon(Icons.add, color: Theme.of(context).primaryColor),
                        SizedBox(width: 8),
                        Text(
                          'add_new_category'.tr,
                          style: TextStyle(
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ...categoryController.categories.map(
                    (cat) =>
                        DropdownMenuItem(value: cat.id, child: Text(cat.name)),
                  ),
                ],
                onChanged: (val) async {
                  if (val == 'add_new') {
                    // Temporarily reset selection
                    setState(() => _selectedCategory = null);
                    final newCategoryId = await Get.dialog(
                      const AddCategoryDialog(),
                    );
                    if (newCategoryId != null && newCategoryId is String) {
                      setState(() {
                        _selectedCategory = newCategoryId;
                      });
                    }
                  } else {
                    setState(() => _selectedCategory = val);
                  }
                },
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Get.back(), child: Text('cancel'.tr)),
        ElevatedButton(
          onPressed: () {
            if (_titleController.text.isNotEmpty) {
              taskController.addTask(
                title: _titleController.text,
                description: _descController.text,
                date: DateTime.now().toIso8601String(),
                categoryId: _selectedCategory,
              );
              Get.back();
            }
          },
          child: Text('save'.tr),
        ),
      ],
    );
  }
}
