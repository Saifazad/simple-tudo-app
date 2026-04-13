import 'package:flutter/material.dart';
import 'package:tudo_app/utils/tudo_list.dart';
import '../constant/constant.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class Mobile extends StatefulWidget {
  Mobile({super.key});

  @override
  State<Mobile> createState() => _MobileState();
}
class _MobileState extends State<Mobile> {

  final _controller = TextEditingController();

  void initState(){
    super.initState();
    loadTask();
  }

  Future<void>loadTask() async{
    final SharedPreferences pref = await SharedPreferences.getInstance();
    final String? SaveData = pref.getString('tudoList');
    if(SaveData != null){
      setState(() {
        tudoList = jsonDecode(SaveData);

      });
    }
  }
  Future<void>updateDataBase()async{
    final SharedPreferences prf = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(tudoList);
    await prf.setString('tudoList', jsonString);

  }



  void chakedTask(int index) {
    setState(() {
      tudoList[index][1] = !tudoList[index][1];
    });
  }

  void saveTask(){
    setState(() {
      tudoList.add([_controller.text, false]);
      updateDataBase();
    });
    _controller.text = "";
  }
  void handleDelete(int index){
    // setState(() {
    //   tudoList.remove([]);
    // });

    print("handle delete ${tudoList.indexed}");
    print("index${index}");

    setState(() {
      tudoList.removeAt(index);
      updateDataBase();

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[200],
      appBar: AppBar(
        title: Text("Simple Tudo App"),
        backgroundColor: Colors.deepPurple,


        foregroundColor: Colors.white,
      ),
      body: Container(
        margin: EdgeInsets.only(top: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: tudoList.length,
                itemBuilder: (context, index) {
                  return TudoList(
                    taskName: tudoList[index][0],
                    isCompleted: tudoList[index][1],
                    onChanged: (value) => chakedTask(index),
                    deleteTask: () => handleDelete(index),
                  );
                },
              ),
            ),
            Container(
              margin: EdgeInsetsGeometry.only(bottom: 40, right: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: TextField(
                          controller: _controller,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.deepPurple.shade100,
                            hintText: "Add a new tudo items",

                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.deepPurple.shade900
                              ),
                              borderRadius: BorderRadius.circular(16)
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.deepPurple.shade900
                              ),
                              borderRadius: BorderRadius.circular(16)
                            )

                          ),
                        ),
                      ),
                    ),
                    FloatingActionButton(
                      onPressed: saveTask,
                      child: Icon(Icons.add),
                    ),
                  ],
                )
            )
          ],
        ),

      ),

    );
  }
}
