import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:todo_list/screen/updatetask_form.dart';

class UpdateTask extends StatefulWidget {
  final String taskId;
  final String uid;
  const UpdateTask({super.key, required this.taskId, required this.uid});

  @override
  State<UpdateTask> createState() => _UpdateTaskState();
}

class _UpdateTaskState extends State<UpdateTask> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Updata Task',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection('task')
            .doc(widget.uid)
            .collection('usertask')
            .doc(widget.taskId)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          final upData = snapshot.data!.data();
          final title = upData?['title'];
          final description = upData?['description'];
          print(title);
          print(description);
          return UpdatetaskForm(
            title: title,
            task: widget.taskId,
            description: description,
            uid: widget.uid,
          );
        },
      ),
    );
  }
}
