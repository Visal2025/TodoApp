
import 'package:flutter/material.dart';

class TodoUi extends StatefulWidget {
  @override
  State<TodoUi> createState() => _TodoUiState();
}

class _TodoUiState extends State<TodoUi> {
  TextEditingController taskController = TextEditingController();
  List<Map<String, dynamic>> taskList = [];
  bool isEditing = false;
  int? editingIndex;

   showBottomSheetTask({bool isEditing = false, int? index}) {
    this.isEditing = isEditing;
    editingIndex = index;
    if (isEditing && index != null) {
      taskController.text = taskList[index]["task"];
    } else {
      taskController.clear();
    }

    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 200,
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                TextField(
                  controller: taskController,
                  decoration: InputDecoration(
                    labelText: isEditing ? "Edit Task" : "Enter Task",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        if (taskController.text.isNotEmpty) {
                          setState(() {
                            if (isEditing && editingIndex != null) {
                              taskList[editingIndex!]['task'] = taskController.text;
                            } else {
                              taskList.add({
                                'task': taskController.text,
                                'isDone': false
                              });
                            }
                          });
                          taskController.clear();
                          Navigator.pop(context);
                        }
                      },
                      child: Text(isEditing ? "Save" : "Add"),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text("Cancel"),
                    ),
                  ],
                )
              ]),
          ));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Todo App")),
      body: taskList.isEmpty
          ? Center(child: Text("No tasks added yet!"))
          : ListView.builder(
              itemCount: taskList.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Checkbox(
                    value: taskList[index]['isDone'],
                    onChanged: (value) {
                      setState(() {
                        taskList[index]['isDone'] = value!;
                      });
                    },
                  ),
                  title: Text(
                    taskList[index]['task'],
                    style: TextStyle(
                      decoration: taskList[index]['isDone']
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {
                          showBottomSheetTask(isEditing: true, index: index);
                        },
                        icon: Icon(Icons.edit),
                      ),
                      IconButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                content: Text("Are u sure?"),
                                actions: [
                                  ElevatedButton(
                                    onPressed: () {
                                      setState(() {
                                        taskList.removeAt(index);
                                      });
                                      Navigator.pop(context);
                                    },
                                    child: Text("Yes"),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text("No"),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        icon: Icon(Icons.delete),
                      ),
                    ]));
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showBottomSheetTask();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

    