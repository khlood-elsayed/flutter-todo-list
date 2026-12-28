import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:to_do_app/task.dart';

Future<void> saveTasks() async {
  final prefs = await SharedPreferences.getInstance();
  List<String> taskStringList = tasks
      .map((task) => jsonEncode(task.toJson()))
      .toList();
  await prefs.setStringList('my_tasks', taskStringList);
}
