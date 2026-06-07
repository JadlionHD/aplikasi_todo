import 'package:fluent_ui/fluent_ui.dart';
import 'package:provider/provider.dart';
import '../models/todo_model.dart';
import '../models/category_model.dart';
import '../services/todo_provider.dart';
import '../utils/constants.dart';
import '../widgets/todo_card.dart';
import '../widgets/add_todo_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showAddTodoDialog() async {
    final result = await showDialog(
      context: context,
      builder: (context) => const AddTodoDialog(),
    );
    if (result != null && result is Todo && mounted) {
      context.read<TodoProvider>().addTodo(result);
    }
  }

  void _showEditTodoDialog(Todo todo) async {
    final result = await showDialog(
      context: context,
      builder: (context) => AddTodoDialog(todo: todo),
    );
    if (result != null && result is Todo && mounted) {
      context.read<TodoProvider>().updateTodo(result);
    }
  }

  void _showDeleteConfirmation(int id) {
    showDialog(
      context: context,
      builder: (context) => ContentDialog(
        title: const Text('Hapus Todo'),
        content: const Text('Apakah Anda yakin ingin menghapus todo ini?'),
        actions: [
          Button(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              context.read<TodoProvider>().deleteTodo(id);
              Navigator.of(context).pop();
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldPage(
      header: PageHeader(
        title: const Text('Todo List'),
        commandBar: CommandBar(
          primaryItems: [
            CommandBarButton(
              icon: const Icon(FluentIcons.add),
              label: const Text('Tambah'),
              onPressed: _showAddTodoDialog,
            ),
          ],
        ),
      ),
      content: Column(
        children: [
          _buildSearchBar(),
          _buildFilterBar(),
          _buildCategoryFilter(),
          _buildStats(),
          Expanded(child: _buildTodoList()),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      child: TextBox(
        controller: _searchController,
        placeholder: 'Cari todo...',
        prefix: const Padding(
          padding: EdgeInsets.only(left: 8.0),
          child: Icon(FluentIcons.search),
        ),
        onChanged: (value) {
          context.read<TodoProvider>().searchTodos(value);
        },
      ),
    );
  }

  Widget _buildFilterBar() {
    return Consumer<TodoProvider>(
      builder: (context, provider, _) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingMedium),
          child: Row(
            children: [
              _buildFilterButton('Semua', provider),
              const SizedBox(width: 8),
              _buildFilterButton('Aktif', provider),
              const SizedBox(width: 8),
              _buildFilterButton('Selesai', provider),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterButton(String filter, TodoProvider provider) {
    final isSelected = provider.currentFilter == filter;
    return Button(
      onPressed: () => provider.setFilter(filter),
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(
          isSelected ? Colors.blue : Colors.transparent,
        ),
        foregroundColor: WidgetStateProperty.all(
          isSelected ? Colors.white : null,
        ),
      ),
      child: Text(filter),
    );
  }

  Widget _buildCategoryFilter() {
    return Consumer<TodoProvider>(
      builder: (context, provider, _) {
        return SizedBox(
          height: 60,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            children: [
              _buildCategoryChip('Semua', null, provider),
              ...AppCategories.all.map(
                (cat) => _buildCategoryChip(cat.name, cat, provider),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCategoryChip(String name, Category? category, TodoProvider provider) {
    final isSelected = provider.selectedCategory == name;
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Button(
        onPressed: () => provider.setCategory(name),
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(
            isSelected
                ? (category?.color ?? Colors.blue)
                : Colors.grey[200].withValues(alpha: 0.3),
          ),
          foregroundColor: WidgetStateProperty.all(
            isSelected ? Colors.white : null,
          ),
        ),
        child: Row(
          children: [
            if (category != null) ...[
              Icon(category.icon, size: 16),
              const SizedBox(width: 6),
            ],
            Text(name),
          ],
        ),
      ),
    );
  }

  Widget _buildStats() {
    return Consumer<TodoProvider>(
      builder: (context, provider, _) {
        return Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.paddingMedium,
            vertical: AppConstants.paddingSmall,
          ),
          child: Row(
            children: [
              _buildStatCard(
                'Total',
                provider.totalTodos.toString(),
                Colors.blue,
              ),
              const SizedBox(width: 8),
              _buildStatCard(
                'Aktif',
                provider.activeTodos.toString(),
                Colors.orange,
              ),
              const SizedBox(width: 8),
              _buildStatCard(
                'Selesai',
                provider.completedTodos.toString(),
                Colors.green,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatCard(String label, String value, Color color) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTodoList() {
    return Consumer<TodoProvider>(
      builder: (context, provider, _) {
        if (provider.isLoading) {
          return const Center(child: ProgressRing());
        }

        if (provider.todos.isEmpty) {
          return _buildEmptyState();
        }

        return ListView.builder(
          itemCount: provider.todos.length,
          itemBuilder: (context, index) {
            final todo = provider.todos[index];
            return TodoCard(
              todo: todo,
              onToggle: () => provider.toggleComplete(todo),
              onEdit: () => _showEditTodoDialog(todo),
              onDelete: () => _showDeleteConfirmation(todo.id ?? 0),
            );
          },
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            FluentIcons.task_list,
            size: 80,
            color: Colors.grey[100],
          ),
          const SizedBox(height: 16),
          Text(
            'Belum ada todo',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[100],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Klik tombol + untuk menambah todo baru',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[100],
            ),
          ),
        ],
      ),
    );
  }
}
