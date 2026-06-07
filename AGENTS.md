## Project Context:
This is a Flutter todo application that has been refactored to follow clean architecture principles:

### Architecture Structure:
```
lib/
├── data/
│   ├── models/          # API/Database models (TodoApiModel)
│   ├── repositories/    # Repository implementations (TodoRepository)
│   └── services/        # Database service (DatabaseService)
├── domain/
│   └── models/          # Clean domain models (Todo, Category)
└── ui/
    ├── core/
    │   ├── theme/       # App theme (AppTheme)
    │   └── constants.dart
    └── features/
        └── home/
            ├── view_models/  # HomeViewModel (extends ChangeNotifier)
            ├── views/        # HomeView (UI components)
            └── widgets/      # TodoCard, AddTodoDialog

```

### Key Technologies:
- Flutter with Fluent UI design system
- Provider for state management (MVVM pattern)
- SQLite (sqflite) for local storage
- Repository pattern for data layer
- Clean separation: Service → Repository → ViewModel → View

### Available Skills:
The project has these Flutter skills in `.agents/skills/`:
1. `flutter-apply-architecture-best-practices` - Layered architecture (UI/Logic/Data)
2. `flutter-build-responsive-layout` - LayoutBuilder, MediaQuery, responsive patterns
3. `flutter-fix-layout-issues` - Layout error resolution (overflows, constraints)

## Requirements for AGENTS.md:

1. **Project Overview** - Brief description of the app and its purpose
2. **Architecture Guidelines** - Explain the layered architecture (Data/Domain/UI)
3. **Code Organization** - Directory structure and file naming conventions
4. **Development Workflow** - How to add new features following MVVM pattern
5. **State Management** - Provider and ChangeNotifier usage
6. **Dependency Injection** - How repositories and view models are injected
7. **Responsive Design** - Guidelines for responsive layouts
8. **Common Tasks** - Examples of common development tasks:
   - Adding a new feature
   - Creating a new screen
   - Adding a new domain model
   - Implementing a repository
9. **Testing Guidelines** - How to write tests (if applicable)
10. **Code Style** - Dart/Flutter conventions to follow
11. **Skills Integration** - How to use the available .agents/skills
12. **Common Pitfalls** - Things to avoid
13. **File Naming Conventions** - Consistent naming patterns

Make it clear, concise, and actionable for AI agents. Use markdown formatting with proper headers, code examples, and checklists where appropriate.
