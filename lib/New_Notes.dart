import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:noted_app/Provider/Notes_Provider.dart';
import 'package:http/http.dart' as http;

class NewNotes extends ConsumerStatefulWidget{
  const NewNotes({super.key, this.existingnote});
   final Map<String,dynamic>? existingnote;
  @override
 ConsumerState<NewNotes> createState() {
   return _NewNotesState();
  }
}

class _NewNotesState extends ConsumerState<NewNotes>{
  final titlecontroller = TextEditingController();
   final contentcontroller = TextEditingController();
   bool isSending = false;

   @override
  void initState() {
    if(widget.existingnote != null){
      titlecontroller.text = widget.existingnote!['title'];
      contentcontroller.text = widget.existingnote!['content'];
    }
    super.initState();
  }

    void notesData() async{
   final enteredTitle = titlecontroller.text;
   final enteredContent = contentcontroller.text;
   setState(() {
     isSending = true;
   });
     final notifier = ref.read(notesNotifier.notifier);
   final noteId = widget.existingnote?['id'];
   if(noteId != null){
    await notifier.editNotes({
      'id' :noteId,
      'title' :enteredTitle,
      'content' : enteredContent
    });
   }
    else{
    final  url = Uri.https('notedapp-db-default-rtdb.firebaseio.com','notes.json');
    await http.post(url,headers: {'Content-Type':'application/json'},
    body:json.encode({'title':enteredTitle,'content':enteredContent}));
   }

    if(!context.mounted){
      return;
    }
 ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.all(5),
          padding: EdgeInsets.symmetric(vertical:3,horizontal: 10),
            backgroundColor:Theme.of(context).snackBarTheme.backgroundColor,content: Text('Note Saved!!!',style: TextStyle(color:Colors.purple,fontSize: 16)))
        );
        Navigator.of(context).pop(true);
   }

   void dispose(){
    super.dispose();
    titlecontroller.dispose(); 
    contentcontroller.dispose();
   }

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
    appBar: AppBar(
      title: Text('Noted.',style: Theme.of(context).appBarTheme.titleTextStyle),
      actions: [TextButton(onPressed: isSending ? null : () {
        notesData();
      }, child:isSending ? SizedBox(width: 16,height: 16,child: CircularProgressIndicator()) :  Text('Save',style:TextStyle(fontSize: 15,color:Colors.purple)))],
    ),
    body:Container(
      width: double.infinity,
      child: Column(
        children: [
          TextField(
            style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),
          controller: titlecontroller,
          cursorColor: Colors.purple,
          
           keyboardType: TextInputType.text,
           decoration: InputDecoration(
            focusedBorder: InputBorder.none,
            enabledBorder:InputBorder.none,
            label: Text('Title',style: Theme.of(context).textTheme.titleLarge,),
           ),
          ),
          TextField(
            controller: contentcontroller,
          cursorColor: Colors.purple,
          maxLines: 50,
          minLines: 2,
           keyboardType: TextInputType.multiline,
           decoration: InputDecoration(
            focusedBorder: InputBorder.none ,
            enabledBorder: InputBorder.none,
            label: Text('Content',style: Theme.of(context).textTheme.bodySmall,),
           ),
          )
        ],
      ),
    ),);
  }
}