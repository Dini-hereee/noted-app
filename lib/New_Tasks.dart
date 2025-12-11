import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:noted_app/Provider/Tasks_Provider.dart';


class NewTasks extends ConsumerStatefulWidget{
  const NewTasks({super.key,this.existingTasks});
  final Map<String,dynamic>? existingTasks;
  @override
  ConsumerState<NewTasks> createState() {
   return _NewTasksState();
  }
}

class _NewTasksState extends ConsumerState<NewTasks>{
   final taskcontroller = TextEditingController();
    bool isSending = false;

    @override void initState() {
  if(widget.existingTasks != null){
     taskcontroller.text = widget.existingTasks!['task'];
  }
    super.initState();
  }
    void tasksData() async{
   final enteredTasks = taskcontroller.text;

   setState(() {
      isSending = true;
   });
   final notifier = ref.read(tasksNotifier.notifier);
   final taskId = widget.existingTasks?['id'];
   if(taskId != null) {
    notifier.editTasks({
      'id':taskId,
      'task':enteredTasks
    });
   }
   else{
    final  url = Uri.https('notedapp-db-default-rtdb.firebaseio.com','tasks.json');
    await http.post(url,headers: {'Content-Type':'application/json'},
    body:json.encode({'task':enteredTasks}));
   }
    

    if(!context.mounted){
      return;
    }
    
     ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.all(5),
          padding: EdgeInsets.symmetric(vertical:3,horizontal: 10),
          backgroundColor:Theme.of(context).snackBarTheme.backgroundColor,content: Text('Task Saved!!!',style: TextStyle(color:Colors.purple,fontSize: 16)))
        );
        Navigator.of(context).pop(true);

   }

@override
  void dispose(){
     taskcontroller.dispose();
    super.dispose();
   
   }

   
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
    appBar: AppBar(
      title: Text('Noted.',style: Theme.of(context).appBarTheme.titleTextStyle),
      actions: [TextButton(onPressed: isSending ? null : () {
        tasksData();
        
      }, child: isSending ? SizedBox(
        width:16  ,height: 16,child: CircularProgressIndicator(color: Colors.purple,) ): Text('Save',style:TextStyle(fontSize: 15,color:Colors.purple))
      )],
    ),
    body:Container(
      width: double.infinity,
      child: Column(
        children: [
          TextField(
          controller: taskcontroller,
          cursorColor: Colors.purple,
           maxLength: 15,
           keyboardType: TextInputType.text,
           decoration: InputDecoration(
            focusedBorder: InputBorder.none,
            enabledBorder:InputBorder.none,
            label: Text('Enter Task',style: Theme.of(context).textTheme.titleLarge,),
           ),
          ),
        ],
      ),
    ),);
  }
}





