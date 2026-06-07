import 'package:fluent_ui/fluent_ui.dart';
import '../models/todo_model.dart';
import '../models/category_model.dart';
import '../utils/constants.dart';

class AddTodoDialog extends StatefulWidget {
  final Todo? todo;

  const AddTodoDialog({super.key, this.todo});

  @override
  State<AddTodoDialog> createState() => _AddTodoDialogState();
}

class _AddTodoDialogState extends State<AddTodoDialog> {
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late String _selectedCategory;
  late int _selectedPriority;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.todo?.title ?? '');
    _descriptionController = TextEditingController(text: widget.todo?.description ?? '');
    _selectedCategory = widget.todo?.category ?? AppConstants.defaultCategory;
    _selectedPriority = widget.todo?.priority ?? AppConstants.defaultPriority;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _saveTodo() {
    if (_titleController.text.trim().isEmpty) {
      return;
    }

    final todo = Todo(
      id: widget.todo?.id,
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim().isNotEmpty
          ? _descriptionController.text.trim()
          : null,
      category: _selectedCategory,
      priority: _selectedPriority,
      createdAt: widget.todo?.createdAt ?? DateTime.now(),
      isCompleted: widget.todo?.isCompleted ?? false,
      completedAt: widget.todo?.completedAt,
    );

    Navigator.of(context).pop(todo);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.todo != null;

    return ContentDialog(
      title: Text(isEdit ? 'Edit Todo' : 'Tambah Todo'),
      content: SizedBox(
        width: 500,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InfoLabel(
              label: 'Judul',
              child: TextBox(
                controller: _titleController,
                placeholder: 'Masukkan judul todo',
                autofocus: true,
              ),
            ),
            const SizedBox(height: 16),
            InfoLabel(
              label: 'Deskripsi (Opsional)',
              child: TextBox(
                controller: _descriptionController,
                placeholder: 'Masukkan deskripsi',
                minLines: 3,
                maxLines: 5,
              ),
            ),
            const SizedBox(height: 16),
            InfoLabel(
              label: 'Kategori',
              child: ComboBox<String>(
                value: _selectedCategory,
                items: AppCategories.names.map((name) {
                  final category = AppCategories.getByName(name)!;
                  return ComboBoxItem<String>(
                    value: name,
                    child: Row(
                      children: [
                        Icon(category.icon, size: 16, color: category.color),
                        const SizedBox(width: 8),
                        Text(name),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value!;
                  });
                },
              ),
            ),
            const SizedBox(height: 16),
            InfoLabel(
              label: 'Prioritas',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: AppConstants.priorities.map((priority) {
                  final priorityValue = priority['value'] as int;
                  final priorityLabel = priority['label'] as String;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedPriority = priorityValue;
                        });
                      },
                      child: Row(
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: _selectedPriority == priorityValue
                                    ? AppConstants.getPriorityColor(priorityValue)
                                    : Colors.grey,
                                width: 2,
                              ),
                            ),
                            child: _selectedPriority == priorityValue
                                ? Center(
                                    child: Container(
                                      width: 12,
                                      height: 12,
                                      decoration: BoxDecoration(
                                        color: AppConstants.getPriorityColor(priorityValue),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  )
                                : null,
                          ),
                          const SizedBox(width: 12),
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: AppConstants.getPriorityColor(priorityValue),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(priorityLabel),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
      actions: [
        Button(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: _saveTodo,
          child: Text(isEdit ? 'Simpan' : 'Tambah'),
        ),
      ],
    );
  }
}
