import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class UpdatetaskForm extends StatefulWidget {
  final String task;
  final String uid;
  final String title;
  final String description;
  const UpdatetaskForm({
    super.key,
    required this.task,
    required this.uid,
    required this.title,
    required this.description,
  });

  @override
  State<UpdatetaskForm> createState() => _UpdatetaskFormState();
}

class _UpdatetaskFormState extends State<UpdatetaskForm> {
  final TextEditingController titleEditingController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  void initState() {
    titleEditingController.text = widget.title;
    descriptionController.text = widget.description;
    super.initState();
  }

  updateTask() async {
    FirebaseFirestore.instance
        .collection('task')
        .doc(widget.uid)
        .collection('usertask')
        .doc(widget.task)
        .update({
          'title': titleEditingController.text,
          'description': descriptionController.text,
        });
  }

  @override
  void dispose() {
    super.dispose();
    titleEditingController.dispose();
    descriptionController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 20),
      child: Column(
        children: [
          TextFormField(
            controller: titleEditingController,
            decoration: InputDecoration(
              hint: Text('tile'),
              label: Text('Tile'),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              prefixIcon: Icon(Icons.title),
            ),
            textInputAction: TextInputAction.next,
          ),
          SizedBox(height: 20),
          TextFormField(
            controller: descriptionController,
            decoration: InputDecoration(
              hint: Text('description'),
              label: Text('description'),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              prefixIcon: Icon(Icons.description),
            ),
            textInputAction: TextInputAction.next,
          ),
          SizedBox(height: 20),

          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              fixedSize: Size(200, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10),
              ),
            ),
            onPressed: () {
              updateTask();
              Navigator.pop(context);
            },
            label: Text(
              'Update',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            icon: Icon(Icons.update, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
