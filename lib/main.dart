import 'package:fluent_ui/fluent_ui.dart';
import 'package:provider/provider.dart';
import 'ui/features/home/views/home_view.dart';
import 'ui/features/home/view_models/home_view_model.dart';
import 'data/repositories/todo_repository.dart';
import 'ui/core/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Dependency injection - create repository and view model
    final todoRepository = TodoRepository();
    final homeViewModel = HomeViewModel(todoRepository: todoRepository);

    return ChangeNotifierProvider.value(
      value: homeViewModel,
      child: FluentApp(
        title: 'Aplikasi Todo',
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.system,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        home: HomeView(viewModel: homeViewModel),
      ),
    );
  }
}
