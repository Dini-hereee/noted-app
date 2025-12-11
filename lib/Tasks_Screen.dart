import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:noted_app/New_Tasks.dart';
import 'package:http/http.dart' as http;
import 'package:noted_app/Provider/Tasks_Provider.dart';

class TasksPage extends ConsumerStatefulWidget{
  const TasksPage({super.key});
  @override
  ConsumerState<TasksPage> createState(){
    return _TaskPageState();
  }
}

class _TaskPageState extends ConsumerState<TasksPage>{
 late Future<List<Map<String,dynamic>>> showTasks;
 @override
  void initState() {
   showTasks = returnData();
    super.initState();
  }
  Future<List<Map<String,dynamic>>> returnData() async{
    final url = Uri.https('notedapp-db-default-rtdb.firebaseio.com','tasks.json');
    final response = await http.get(url);
   if(response.body == 'null'){
    return [];
   }
    final Map<String,dynamic>resData = json.decode(response.body);
    List<Map<String,dynamic>> loadedTasks = [];
    for(var item in resData.entries){
     loadedTasks.add({
      'id':item.key,
      'task':item.value['task']
     });
    }
    return loadedTasks;
  }


@override
  Widget build(BuildContext context) {
    final notifier = ref.watch(tasksNotifier.notifier);
   return Scaffold(
    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
    appBar: AppBar(
      title: Text('Noted.',style: Theme.of(context).appBarTheme.titleTextStyle),
    ),
    body:Stack(
      children: [
        FutureBuilder(future: showTasks, builder: (ctx,snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return Center(
              child: CircularProgressIndicator(color: Colors.purple),
            );
          }

          if(snapshot.hasError){
            return Center(
              child: Text('Error loading tasks.Please try again!',style: Theme.of(context).textTheme.bodySmall),
            );
          }

           final loadtasks = snapshot.data;
         
      if(loadtasks == null || loadtasks.isEmpty){
        return Center(
          child: Text('No tasks added yet!',style: Theme.of(context).textTheme.bodySmall),
        );
      }
          return ListView.builder(itemCount:loadtasks.length,itemBuilder:(ctx,index) =>Dismissible(key: ValueKey(loadtasks[index]['id']), confirmDismiss: (direction) async {
             final showTitle = loadtasks[index]['task'];
           return await showDialog(context: context, builder: (ctx) => AlertDialog (backgroundColor: Colors.black,
              title: Text('Delete " $showTitle"',style: Theme.of(context).textTheme.titleLarge),
              content:Text('Are you sure you want to delete the task!',style: Theme.of(context).textTheme.bodySmall),
              actions: [
                TextButton(onPressed: () {Navigator.of(context).pop(false);}, child: Text('Cancel',style: TextStyle(color: Colors.white),)),
                 TextButton(onPressed: () {
                  Navigator.of(context).pop(true);}, style: TextButton.styleFrom(backgroundColor: Colors.purple),child: Text('Delete',style: TextStyle(color: Colors.white))),
              ],
            ));
          },
          onDismissed: 
          (direction) async {
             await notifier.removeTasks(loadtasks[index]['id']); 
             setState(() {
             showTasks = returnData();
           });
          },child: Card(
            color: Theme.of(context).cardTheme.color,
            child: Padding(padding: 
            EdgeInsets.symmetric(vertical: 10,horizontal: 10),
            child: ListTile(
              title:  Text(loadtasks[index]['task'],style: Theme.of(context).textTheme.bodyLarge),
              trailing: IconButton(onPressed: ()async {
                final result = await Navigator.of(context).push(MaterialPageRoute(builder: (ctx) => NewTasks(existingTasks:loadtasks[index])));
            if(result == true){
              setState(() {
                showTasks = returnData();
              });
            }
              }, icon: Icon(Icons.edit,color: Colors.black)),
            )),

          ) ));
        }),
        Positioned(bottom:40,right: 12,child: IconButton(onPressed: () async{
        final result = await Navigator.of(context).push(MaterialPageRoute(builder: (ctx) => NewTasks())); 
        if(result == true){
         setState(() {
              showTasks = returnData();
            });
        } 
        }, style: IconButton.styleFrom(backgroundColor: Colors.purple),icon: Icon(Icons.add,color: Colors.black)))
         ],
    )
   );
  }
}





