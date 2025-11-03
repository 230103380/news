import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

const Map<String, dynamic> map = {
  "id": 1,
  "text": 'texttt',
  "createdAt": "2025-10-12T02:26:49.729Z",
};

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<TodoModel> todos = [
    TodoModel.fromMap(map),
    TodoModel(createdAt: DateTime.now(), text: 'texxttt', id: 1),
    TodoModel(createdAt: DateTime.now(), text: 'texxttt', id: 1),
    TodoModel(createdAt: DateTime.now(), text: 'texxttt', id: 1),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AppBar'), backgroundColor: Colors.white),
      body: ListView.builder(
        itemBuilder: (context, index) {
          final todo = todos[index];
          return ListTile(
            title: Text(todo.text),
            subtitle: Text(todo.createdAt.toString()),
            leading: Text(todo.id.toString()),
          );
        },
        itemCount: todos.length,
      ),
    );
  }
}

class ApiService {
  Future<List<TodoModel>?> fetchTodos() async {
    final url = Uri.parse(
      '"https://68eb9a7676b3362414ce2390.mockapi.io/todos"',
    );
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final body = response.body;
      final result = jsonDecode(body) as List<Map<String, dynamic>>;
      final todoes = result.map((e) {
        return TodoModel(
          text: e['text'],
          id: e[2],
          createdAt: e['2025-10-12T02:26:49.729Z'],
        );
      }).toList();
      return todoes;
    }
  }
}

class TodoModel {
  final DateTime createdAt;
  final String text;
  final int id;

  TodoModel({required this.createdAt, required this.text, required this.id});
  factory TodoModel.fromMap(Map<String, dynamic> map) {
    return TodoModel(
      createdAt: DateTime.parse(map['createdAt']),
      text: map['text'],
      id: map['id'],
    );
  }
}
