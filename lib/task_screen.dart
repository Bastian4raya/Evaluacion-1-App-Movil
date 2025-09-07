import 'package:flutter/material.dart';

class TaskScreen extends StatelessWidget {
  final String? email;
  const TaskScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Agenda'),
          backgroundColor: const Color.fromARGB(255, 237, 179, 165),
        ),
        body: Center(
          child: Text('Bienvenido a la pasteleria $email'), //Texto al centro de la pantalla
        ), floatingActionButton: FloatingActionButton(
          onPressed: () {
          }, child: const Icon(Icons.add),
        ),
      );
  }
}