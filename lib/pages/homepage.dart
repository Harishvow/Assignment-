
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:my_app/data/database.dart';
import 'package:my_app/util/dialogbox.dart';
import 'package:my_app/util/todolsit.dart';
 class HomePage extends StatefulWidget {
   HomePage({super.key, required});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
   final _controller= TextEditingController();
   
  ToDodatabase db=ToDodatabase();
  @override
  void initState() {
    if(mybox.get("TODOLIST")==null){
      db.createinitaldata();

    }else{
      db.loaddata();
    }
    
    super.initState();
  }
   final mybox=Hive.box("Mybox");
  void checkboxchanged(bool ? value,int index){
    setState(() {
        db.toDolsit[index][1] = !db.toDolsit[index][1];
    });
    db.updatedatabase();
  }
  void saveNewTask(){
    setState(() {
      db.toDolsit.add([_controller.text,false]);
      
    });
    print("Saving: ${_controller.text}");
      _controller.clear();
    Navigator.of(context).pop();
    db.updatedatabase();
  }
 
  void createNewTask(){
    showDialog(context: context,
      builder:(context){
      return DialogBox( 
      controller: _controller,
      onSave:saveNewTask ,
      onCancel: ()=> Navigator.of(context).pop(),);
    
    },);
  }
  void deleteTask(int index){
    setState(() {
      db.toDolsit.removeAt(index);
      
    });
    db.updatedatabase();
    

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.yellow[200],
      appBar: AppBar(
        title: Text("TODO",
        style: TextStyle(
      

        ),),
        backgroundColor:const Color.fromARGB(255, 251, 227, 13) ,
      elevation: 0,
      
  
      ),
      floatingActionButton: FloatingActionButton(onPressed: 
      createNewTask,
      child: Icon(Icons.add),
      backgroundColor: Colors.yellow,),
      body: ListView.builder(itemCount: db.toDolsit.length,
      itemBuilder: (context,index){
        return Todotile(
          taskName: db.toDolsit[index][0], 
           taskCompleted: db.toDolsit[index][1], 
           onChanged: (value)=>checkboxchanged(value,index),
           deleteFunction:(context)=>deleteTask(index));
      },)
    );
  }
}