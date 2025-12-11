import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:noted_app/New_Notes.dart';
import 'package:http/http.dart' as http;
import 'package:noted_app/Provider/Notes_Provider.dart';

class NotesPage extends ConsumerStatefulWidget{
  const NotesPage({super.key});
 ConsumerState<NotesPage> createState(){
    return _NotesPagesState();
  }
  }

  class _NotesPagesState extends ConsumerState<NotesPage>{
  List<Map<String,dynamic>> notesList = [];
   late Future<List<Map<String,dynamic>>> loadedNotesItems;

  @override
  void initState() {
    super.initState();
   loadedNotesItems = returnData();
  }
    
 Future<List<Map<String,dynamic>>> returnData() async{
    final url = Uri.https('notedapp-db-default-rtdb.firebaseio.com','notes.json');
    final response = await http.get(url);
    if(response.body == 'null'){
   return [];
   }
    final Map<String,dynamic>resData = json.decode(response.body);
     List<Map<String,dynamic>> loadedNotes = [];
    for(var item in resData.entries){
     loadedNotes.add({
      'id' : item.key,
      'title':item.value['title'],
      'content':item.value['content']
     });
    }

     setState(() {
       notesList = loadedNotes;
     });

    return loadedNotes;
  }
  @override
  Widget build(BuildContext context) {
    final notifier = ref.watch(notesNotifier.notifier);
   return Scaffold(
    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
    appBar: AppBar(
      title: Text('Noted.',style: Theme.of(context).appBarTheme.titleTextStyle),
    ),
    body:Stack(
      children: [
         FutureBuilder(future: loadedNotesItems, builder: (content,snapshot) {
      if(snapshot.connectionState == ConnectionState.waiting){
        return Center(
          child: CircularProgressIndicator(
            color: Colors.purple,
          ),
        );
      }
      if(snapshot.hasError){
        return Center(
          child: Text('Error loading notes.Please try again!',style: Theme.of(context).textTheme.bodySmall),
        );
      }

      final loadNotes = snapshot.data;
      if(loadNotes == null || loadNotes.isEmpty){
        return Center(
          child: Text('No notes added yet!',style: Theme.of(context).textTheme.bodySmall),
        );
      }

      return   ListView.builder(itemCount: loadNotes.length,itemBuilder: (ctx,index) => Dismissible(key: ValueKey(loadNotes[index]['id']), 
      confirmDismiss: (direction) async{
        final showNoteTitle = loadNotes[index]['title'];
        return await showDialog(context: context, builder: (ctx) => AlertDialog (backgroundColor: Colors.black,
              title: Text('Delete " $showNoteTitle"',style: Theme.of(context).textTheme.titleLarge),
              content:Text('Are you sure you want to delete the note!',style: Theme.of(context).textTheme.bodySmall),
              actions: [
                TextButton(onPressed: () {Navigator.of(context).pop(false);}, child: Text('Cancel',style: TextStyle(color: Colors.white),)),
                 TextButton(onPressed: () {
                  Navigator.of(context).pop(true);}, style: TextButton.styleFrom(backgroundColor: Colors.purple),child: Text('Delete',style: TextStyle(color: Colors.white))),
              ],
            ));
        
      }
      ,onDismissed: (direction) async{
          await notifier.removeNotes(loadNotes[index]['id']);
          setState(() {
            loadedNotesItems = returnData();
          });
        },child: Card(
          color: Theme.of(context).cardTheme.color,
          child: Padding(padding: EdgeInsets.all(15),
          child: ListTile(
            title: Text(loadNotes[index]['title'],style: Theme.of(context).textTheme.titleLarge),
            trailing: IconButton(onPressed: () async{
            final result = await Navigator.of(context).push(MaterialPageRoute(builder: (ctx) => NewNotes(existingnote:loadNotes[index])));
            if(result == true){
              
              setState(() {
                loadedNotesItems = returnData();
              });
            }
            }, icon: Icon(Icons.edit,color: Colors.black,)),
            subtitle: 
              Text(loadNotes[index]['content'],style:Theme.of(context).textTheme.bodySmall),
          )
           )
        )));
    }),
     Positioned(bottom:40,right: 12,child: IconButton(onPressed: () async{
        final result = await Navigator.of(context).push(MaterialPageRoute(builder: (ctx) => NewNotes())); 
        if(result == true){
         setState(() {
              loadedNotesItems = returnData();
            });
        } 
        }, style: IconButton.styleFrom(backgroundColor: Colors.purple),icon: Icon(Icons.add,color: Colors.black)))
      ],
    )
   );
  }
}





      