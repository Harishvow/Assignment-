
import 'package:flutter/material.dart';
import 'package:my_app/util/buttons.dart';
class DialogBox extends StatelessWidget {
  final  controller;
  final  onSave;
  final onCancel;

  DialogBox({super.key,required this.controller, required this.onSave,required this.onCancel});


  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.yellow,
      content: Container(
        height: 120,
        child:Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextField(
              controller:controller ,
              decoration: InputDecoration(
                
                hintText: "enter your task"
              ),
              
            ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children:[
             
              MyButtons(text: "Save", onPressed:onSave ),
              const SizedBox(width: 4,),

              MyButtons(text: "Cancel", onPressed:onCancel ),

            ],
          )
          ],
      
        ),
        
      
      ),

    );
  }
}