import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> groups = [];

  
  void addGroup(String title) {
    setState(() {
      groups.add({
        "title": title,
        "tasks": [],
      });
    });
  }

  
  void addTask(int groupIndex, String taskTitle) {
    setState(() {
      groups[groupIndex]["tasks"].add({
        "title": taskTitle,
        "isDone": false,
      });
    });
  }

  
  void toggleTask(int groupIndex, int taskIndex) {
    setState(() {
      var task = groups[groupIndex]["tasks"][taskIndex];
      task["isDone"] = !task["isDone"];
    });
  }

  
  void deleteTask(int groupIndex, int taskIndex) {
    setState(() {
      groups[groupIndex]["tasks"].removeAt(taskIndex);
    });
  }

  
  void showAddGroupDialog() {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("New List"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: "Enter title",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                addGroup(controller.text.trim());
              }
              Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  
  void showAddTaskDialog(int groupIndex) {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add Task"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: "Enter task...",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                addTask(groupIndex, controller.text.trim());
              }
              Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("To-Do List"),
      ),

      body: Padding(
        padding: const EdgeInsets.only(bottom: 80),
        child: groups.isEmpty
            ? const Center(child: Text("No categories yet"))
            : ListView.builder(
                itemCount: groups.length,
                itemBuilder: (context, groupIndex) {
                  var group = groups[groupIndex];

                  return Card(
                    margin: const EdgeInsets.all(10),
                    child: ExpansionTile(
                      title: Text(
                        group["title"],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      children: [
                        ...List.generate(group["tasks"].length, (taskIndex) {
                          var task = group["tasks"][taskIndex];

                          return ListTile(
                            leading: Checkbox(
                              value: task["isDone"],
                              onChanged: (value) {
                                toggleTask(groupIndex, taskIndex);
                              },
                            ),
                            title: Text(
                              task["title"],
                              style: TextStyle(
                                decoration: task["isDone"]
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () =>
                                  deleteTask(groupIndex, taskIndex),
                            ),
                          );
                        }),

                        TextButton(
                          onPressed: () {
                            showAddTaskDialog(groupIndex);
                          },
                          child: const Text("Add Task"),
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),

      floatingActionButton: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: ElevatedButton(
            onPressed: showAddGroupDialog,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
            child: const Text(
              "New List",
              style: TextStyle(fontSize: 18),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}