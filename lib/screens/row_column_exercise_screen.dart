import 'package:fluent_ui/fluent_ui.dart';

class RowColumnExerciseScreen extends StatelessWidget {
  const RowColumnExerciseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldPage(
      header: const PageHeader(
        title: Text('Latihan Row dan Column Flutter'),
      ),
      content: SingleChildScrollView(
        child: Column(
          children: [
            // Row 1: Two containers (blue and red)
            Row(
              children: [
                Container(
                  height: 100,
                  width: MediaQuery.of(context).size.width / 2,
                  color: Colors.blue,
                  alignment: Alignment.center,
                  child: const Text(
                    'Blue',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  height: 100,
                  width: MediaQuery.of(context).size.width / 2,
                  color: Colors.red,
                  alignment: Alignment.center,
                  child: const Text(
                    'Red',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            // Column 1: Two containers (green and yellow)
            Row(
              children: [
                Container(
                  height: 150,
                  width: MediaQuery.of(context).size.width / 2,
                  color: Colors.green,
                  alignment: Alignment.center,
                  child: const Text(
                    'Green',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  height: 150,
                  width: MediaQuery.of(context).size.width / 2,
                  color: Colors.yellow,
                  alignment: Alignment.center,
                  child: const Text(
                    'Yellow',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            // Row 2: Two containers (orange and purple)
            Row(
              children: [
                Container(
                  height: 80,
                  width: MediaQuery.of(context).size.width / 2,
                  color: Colors.orange,
                  alignment: Alignment.center,
                  child: const Text(
                    'Orange',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  height: 80,
                  width: MediaQuery.of(context).size.width / 2,
                  color: Colors.purple,
                  alignment: Alignment.center,
                  child: const Text(
                    'Purple',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Selamat datang di aplikasi Scaffold!',
                style: TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
            ),

            // FloatingActionButton with belt icon
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: IconButton(
                icon: const Icon(
                  FluentIcons.border_dot,
                  size: 28,
                  color: Colors.white,
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => ContentDialog(
                      title: const Text('Notifikasi'),
                      content: const Text('Tombol Aksi Ditekan!'),
                      actions: [
                        FilledButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
