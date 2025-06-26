

import 'package:hive/hive.dart';
class  ToDodatabase{
  List toDolsit=[];
  final mybox=Hive.box("Mybox");


  void createinitaldata(){
    toDolsit=[
      ["make coffe",false]
    ];
  }
  void loaddata(){
    toDolsit=mybox.get("TODOLIST");
  }
  void updatedatabase(){
    mybox.put("TODOLIST", toDolsit);
  }
}