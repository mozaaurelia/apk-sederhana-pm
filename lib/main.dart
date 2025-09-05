import 'package:flutter/material.dart';
import 'package:provider/provider.dart';   // paket provider resmi
import 'provider.dart';                    // file provider kamu
import 'item.dart';                        // widget custom TodoItem

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => TodoProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do Mini',
      theme: ThemeData(primarySwatch: Colors.pink),
      initialRoute: '/',
      routes: {
        '/': (_) => const HomeScreen(),
        '/add': (_) => const AddTodoScreen(),
      },
    );
  }
}

// Layar Home
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final todos = context.watch<TodoProvider>().todos;

    return Scaffold(
      appBar: AppBar(title: const Text("My To-Do List")),
      body: todos.isEmpty
          ? const Center(child: Text("Belum ada tugas"))
          : ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) => TodoItem(index: index), // ✅ FIX
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/add'),
        child: const Icon(Icons.add),
      ),
    );
  }
}

// Layar Tambah Todo
class AddTodoScreen extends StatefulWidget {
  const AddTodoScreen({super.key});

  @override
  State<AddTodoScreen> createState() => _AddTodoScreenState();
}

class _AddTodoScreenState extends State<AddTodoScreen> {
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Tugas")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Judul Tugas",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                context.read<TodoProvider>().addTodo(_controller.text);
                Navigator.pop(context);
              },
              icon: const Icon(Icons.save),
              label: const Text("Simpan"),
            )
          ],
        ),
      ),
    );
  }
}
