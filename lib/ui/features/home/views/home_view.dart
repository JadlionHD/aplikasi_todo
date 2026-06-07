import 'package:fluent_ui/fluent_ui.dart';
import '../view_models/home_view_model.dart';
import '../../../../domain/models/todo.dart';
import '../../../../domain/models/category.dart';
import '../../../core/constants.dart';
import '../widgets/todo_card.dart';
import '../widgets/add_todo_dialog.dart';

class HomeView extends StatefulWidget {
  final HomeViewModel viewModel;

  const HomeView({super.key, required this.viewModel});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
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
      widget.viewModel.addTodo(result);
    }
  }

  void _showEditTodoDialog(Todo todo) async {
    final result = await showDialog(
      context: context,
      builder: (context) => AddTodoDialog(todo: todo),
    );
    if (result != null && result is Todo && mounted) {
      widget.viewModel.updateTodo(result);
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
              widget.viewModel.deleteTodo(id);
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
      content: LayoutBuilder(
        builder: (context, constraints) {
          // Responsive layout based on available width
          final isLargeScreen = constraints.maxWidth > AppConstants.tabletBreakpoint;

          return Column(
            children: [
              _buildSearchBar(),
              _buildFilterBar(),
              _buildCategoryFilter(),
              _buildStats(isLargeScreen),
              Expanded(child: _buildTodoList(isLargeScreen)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 800),
        child: TextBox(
          controller: _searchController,
          placeholder: 'Cari todo...',
          prefix: const Padding(
            padding: EdgeInsets.only(left: 8.0),
            child: Icon(FluentIcons.search),
          ),
          onChanged: (value) {
            widget.viewModel.searchTodos(value);
          },
        ),
      ),
    );
  }

  Widget _buildFilterBar() {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingMedium),
          child: Row(
            children: [
              _buildFilterButton('Semua'),
              const SizedBox(width: 8),
              _buildFilterButton('Aktif'),
              const SizedBox(width: 8),
              _buildFilterButton('Selesai'),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterButton(String filter) {
    final isSelected = widget.viewModel.currentFilter == filter;
    return Button(
      onPressed: () => widget.viewModel.setFilter(filter),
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
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        return SizedBox(
          height: 60,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            children: [
              _buildCategoryChip('Semua', null),
              ...AppCategories.all.map(
                (cat) => _buildCategoryChip(cat.name, cat),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCategoryChip(String name, Category? category) {
    final isSelected = widget.viewModel.selectedCategory == name;
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Button(
        onPressed: () => widget.viewModel.setCategory(name),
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

  Widget _buildStats(bool isLargeScreen) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        return Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isLargeScreen ? 1200 : double.infinity,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.paddingMedium,
                vertical: AppConstants.paddingSmall,
              ),
              child: Row(
                children: [
                  _buildStatCard(
                    'Total',
                    widget.viewModel.totalTodos.toString(),
                    Colors.blue,
                  ),
                  const SizedBox(width: 8),
                  _buildStatCard(
                    'Aktif',
                    widget.viewModel.activeTodos.toString(),
                    Colors.orange,
                  ),
                  const SizedBox(width: 8),
                  _buildStatCard(
                    'Selesai',
                    widget.viewModel.completedTodos.toString(),
                    Colors.green,
                  ),
                ],
              ),
            ),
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

  Widget _buildTodoList(bool isLargeScreen) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        if (widget.viewModel.isLoading) {
          return const Center(child: ProgressRing());
        }

        if (widget.viewModel.todos.isEmpty) {
          return _buildEmptyState();
        }

        return Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isLargeScreen ? 1200 : double.infinity,
            ),
            child: ListView.builder(
              itemCount: widget.viewModel.todos.length,
              itemBuilder: (context, index) {
                final todo = widget.viewModel.todos[index];
                return TodoCard(
                  todo: todo,
                  onToggle: () => widget.viewModel.toggleComplete(todo),
                  onEdit: () => _showEditTodoDialog(todo),
                  onDelete: () => _showDeleteConfirmation(todo.id ?? 0),
                );
              },
            ),
          ),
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
