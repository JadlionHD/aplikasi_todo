import 'package:fluent_ui/fluent_ui.dart';
import 'home_screen.dart';
import 'scaffold_exercise_screen.dart';
import 'container_exercise_screen.dart';
import 'row_column_exercise_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return NavigationView(
      pane: NavigationPane(
        selected: _selectedIndex,
        onChanged: (index) => setState(() => _selectedIndex = index),
        displayMode: PaneDisplayMode.compact,
        header: const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'Aplikasi Todo',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        items: [
          PaneItem(
            icon: const Icon(FluentIcons.task_list),
            title: const Text('Todo List'),
            body: const HomeScreen(),
          ),
          PaneItemSeparator(),
          PaneItem(
            icon: const Icon(FluentIcons.page),
            title: const Text('Tugas Scaffold'),
            body: const ScaffoldExerciseScreen(),
          ),
          PaneItem(
            icon: const Icon(FluentIcons.page_solid),
            title: const Text('Tugas Container'),
            body: const ContainerExerciseScreen(),
          ),
          PaneItem(
            icon: const Icon(FluentIcons.column_options),
            title: const Text('Tugas Row & Column'),
            body: const RowColumnExerciseScreen(),
          ),
        ],
      ),
    );
  }
}
