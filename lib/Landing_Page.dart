import 'package:flutter/material.dart';
import 'package:noted_app/New_Notes.dart';
import 'package:noted_app/New_Tasks.dart';

class LandingPage extends StatefulWidget{
  const LandingPage({super.key});
  @override
  State<LandingPage> createState() {
    return _LandingPageState();
  }
}

class _LandingPageState extends State<LandingPage>{
  @override
  Widget build(BuildContext context) {
   return Scaffold(
    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
    appBar: AppBar(
      title: Text('Noted.',style: Theme.of(context).appBarTheme.titleTextStyle),
    ),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(onPressed: () {
            showModalBottomSheet(context: context, builder: (ctx) {
              return Container(
                color: Colors.black,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      title: Text('Add Notes',style: TextStyle(color: Colors.purple,fontSize: 18)),
                      onTap: () {
                        Navigator.of(context).pop();
                      Navigator.of(context).push(MaterialPageRoute(builder: (ctx) => NewNotes()));
                      }),
                        ListTile(
                      title: Text('Add Tasks',style: TextStyle(color: Colors.purple,fontSize: 18)),
                      onTap: () {
                        Navigator.of(context).pop();
                      Navigator.of(context).push(MaterialPageRoute(builder: (ctx) => NewTasks()));
                      },
                    )
                  ],
                ),
              );
            });
          }, icon: Icon(Icons.add_circle)),
          Text('Create your note/task here!',style: Theme.of(context).textTheme.bodySmall)
        ],
      ),
    ),
   );
  }
}

