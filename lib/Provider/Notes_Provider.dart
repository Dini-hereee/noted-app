import 'dart:convert';

import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart' as http;

class NotesProvider extends StateNotifier<List<Map<String,dynamic>>>{
   NotesProvider():super([]);
   
 Future<void> removeNotes(String id) async{
   final  url = Uri.https('notedapp-db-default-rtdb.firebaseio.com','notes/$id.json');
  await http.delete(url);
   state = state.where((notes) => notes['id'] != id).toList();
  }

  Future<void> editNotes(Map<String,dynamic> notes) async{
    final noteId = notes['id']; 
     final url = Uri.https('notedapp-db-default-rtdb.firebaseio.com', 'notes/$noteId.json');
      await http.patch(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'title': notes['title'],'content': notes['content']}),
      );
      state = [...state,{'id' : noteId,'title' : notes['title'],'content' :notes['content']}];
  }
}
final notesNotifier = StateNotifierProvider<NotesProvider,List<Map<String,dynamic>>> ((ref) {
  return NotesProvider();
}
);