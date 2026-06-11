import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart%20';
import 'package:practice/Student_Provider.dart';
import 'package:provider/provider.dart';

class Student_Page extends StatelessWidget{

  final TextEditingController controller=TextEditingController();
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Student List"),
      ),

      body: Padding(padding:
      EdgeInsets.all(15),

        child: Column(
          children: [
            TextField(
              controller: controller,

              decoration: InputDecoration(
                hintText: "Enter Student Name",
                border: OutlineInputBorder(),
              ),
            ),

            ElevatedButton(onPressed: (){
              if(controller.text.isNotEmpty){
                context
                .read<Student_Provider>()
                    .addStudent(controller.text);

                controller.clear();
              }
            },
              child: Text("Add Student"),
            ),
            SizedBox(height: 20),

            Expanded(
                child:Consumer<Student_Provider>(
                    builder: (context,provider,child){
                      return ListView.builder(
                          itemCount: provider.students.length,
                          itemBuilder: (context,index){
                        return Card(
                          child: ListTile(
                            title: Text(
                              provider.students[index],
                            ),

                              trailing:Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit),
                                  onPressed: () {

                                    TextEditingController editController =
                                    TextEditingController(
                                      text: provider.students[index],
                                    );

                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return AlertDialog(
                                          title: const Text("Update Student"),

                                          content: TextField(
                                            controller: editController,
                                          ),

                                          actions: [
                                            TextButton(
                                              onPressed: () {

                                                context
                                                    .read<Student_Provider>()
                                                    .UpdateStudent(
                                                  index,
                                                  editController.text,
                                                );

                                                Navigator.pop(context);
                                              },
                                              child: const Text("Update"),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                ),


                                IconButton(
                                  icon: Icon(Icons.delete),
                                  onPressed: (){
                                    provider.deleteStudent(index);
                                  },
                                ),

                              ],
                            )

                          ),
                        );
                      },
                      );
                    },
                ),
            ),
        ],

        ),

      ),

    );
  }


}
