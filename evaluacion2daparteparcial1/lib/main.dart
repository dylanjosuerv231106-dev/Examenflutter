import 'package:flutter/material.dart';

void main() {
  runApp(const TaskFlowApp());
}

class TaskFlowApp extends StatelessWidget {
  const TaskFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TaskFlow',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const TaskHomePage(),
    );
  }
}

// MODELO DE TAREA
class Task {
  String title;
  bool completed;

  Task({required this.title, this.completed = false});
}

// PANTALLA PRINCIPAL
class TaskHomePage extends StatefulWidget {
  const TaskHomePage({super.key});

  @override
  State<TaskHomePage> createState() => _TaskHomePageState();
}

class _TaskHomePageState extends State<TaskHomePage> {
  final TextEditingController _taskController = TextEditingController();
  final List<Task> _tasks = [];

  // AGREGAR TAREA
  void _addTask() {
    String text = _taskController.text.trim();

    if (text.isEmpty) {
      _showMessage('La tarea no puede estar vacía');
      return;
    }

    setState(() {
      _tasks.add(Task(title: text));
    });

    _taskController.clear();
  }

  // MARCAR COMO COMPLETADA
  void _toggleTask(int index) {
    setState(() {
      _tasks[index].completed = !_tasks[index].completed;
    });
  }

  // ELIMINAR TAREA
  void _deleteTask(int index) {
    setState(() {
      _tasks.removeAt(index);
    });
  }

  // MENSAJE EMERGENTE
  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  int get completedTasks =>
      _tasks.where((task) => task.completed).length;

  int get pendingTasks =>
      _tasks.where((task) => !task.completed).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TaskFlow - Gestión de Tareas'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // RESUMEN
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text('Pendientes: $pendingTasks'),
                    Text('Completadas: $completedTasks'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // CAMPO DE TEXTO
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _taskController,
                    decoration: const InputDecoration(
                      labelText: 'Ingrese una tarea',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _addTask,
                  child: const Icon(Icons.add),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // LISTA DE TAREAS
            Expanded(
              child: _tasks.isEmpty
                  ? const Center(
                      child: Text(
                        'No hay tareas registradas',
                        style: TextStyle(fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _tasks.length,
                      itemBuilder: (context, index) {
                        final task = _tasks[index];

                        return Card(
                          child: ListTile(
                            leading: Checkbox(
                              value: task.completed,
                              onChanged: (_) => _toggleTask(index),
                            ),
                            title: Text(
                              task.title,
                              style: TextStyle(
                                decoration: task.completed
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete,
                                  color: Colors.red),
                              onPressed: () => _deleteTask(index),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
