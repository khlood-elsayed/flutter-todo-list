import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:to_do_app/pref.dart';
import 'package:to_do_app/task.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController myController = TextEditingController();
  String? errormessage;
  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? savedTasks = prefs.getStringList('my_tasks');
    if (savedTasks != null) {
      setState(() {
        tasks = savedTasks
            .map((item) => Task.fromJson(jsonDecode(item)))
            .toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'To-Do-List',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.pinkAccent[100],
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              '${tasks.where((task) => task.isDone).length}',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('/', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              '${tasks.length}',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pinkAccent[100],
        onPressed: () {
          setState(() {
            errormessage = null;
          });
          showDialog(
            context: context,
            builder: (context) {
              return StatefulBuilder(
                builder: (BuildContext context, StateSetter setDialogState) {
                  return AlertDialog(
                    backgroundColor: Colors.white,
                    shadowColor: Colors.pinkAccent[100],
                    title: Text('Add a Task'),
                    content: TextField(
                      controller: myController,
                      decoration: InputDecoration(
                        hintText: 'Enter your Task',
                        errorText: errormessage,
                      ),
                    ),
                    actions: [
                      ElevatedButton(
                        style: ButtonStyle(
                          overlayColor: WidgetStatePropertyAll(
                            Colors.pinkAccent[100],
                          ),
                        ),
                        onPressed: () {
                          errormessage = null;
                          Navigator.pop(context);
                        },
                        child: Text(
                          'Cancel',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                      ElevatedButton(
                        style: ButtonStyle(
                          overlayColor: WidgetStatePropertyAll(
                            Colors.pinkAccent[100],
                          ),
                        ),
                        onPressed: () {
                          if (myController.text.isNotEmpty) {
                            setState(() {
                              tasks.add(
                                Task(title: myController.text, isDone: false),
                              );
                              saveTasks();
                            });
                            myController.clear();
                            errormessage = '';
                            Navigator.pop(context);
                          } else {
                            setDialogState(() {
                              errormessage = 'Please Enter Task';
                            });
                          }
                        },
                        child: Text(
                          'Add',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          );
        },
        child: Icon(Icons.add, color: Colors.white),
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return Dismissible(
            key: ObjectKey(tasks[index]),
            onDismissed: (direction) => setState(() {
              tasks.removeAt(index);
              saveTasks();
            }),
            direction: DismissDirection.startToEnd,
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerLeft,
              child: Icon(Icons.delete, color: Colors.white),
            ),
            child: CheckboxListTile(
              value: tasks[index].isDone,
              title: Text(
                tasks[index].title,
                style: TextStyle(
                  decoration: tasks[index].isDone
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),
              onChanged: (bool? value) {
                setState(() {
                  tasks[index].isDone = value!;
                  saveTasks();
                });
              },
            ),
          );
        },
        itemCount: tasks.length,
      ),
    );
  }
}
