import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:flutter_riverpod/legacy.dart';

class TasksProvider extends StateNotifier<List<Map<String,dynamic>>>{
   TasksProvider():super([]);
   var enteredTasks = '';
  


 Future<void> removeTasks(String id) async{
   final  url = Uri.https('notedapp-db-default-rtdb.firebaseio.com','tasks/$id.json');
  await http.delete(url);
   state = state.where((task) => task['id'] != id).toList();
  }

   Future<void> editTasks(Map<String,dynamic> tasks) async{
    final taskId = tasks['id']; 
     final url = Uri.https('notedapp-db-default-rtdb.firebaseio.com','tasks/$taskId.json');
      await http.patch(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'task': tasks['task']}),
      );
      state = [...state,{'id' : taskId,'task':tasks['task']}];
  }
}

final tasksNotifier = StateNotifierProvider<TasksProvider,List<Map<String,dynamic>>> ((ref) {
  return TasksProvider();
}
);