import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Demo Page',
      theme: ThemeData(primarySwatch: Colors.grey),
      home: HomeScreen(),
    );
  }
}

// class PersonModel {
//   int id;
//   String name;
//   int age;

//   PersonModel({required this.id, required this.name, required this.age});

//   factory PersonModel.fromJson(Map<String, dynamic> json) {
//     return PersonModel(id: json['id'], name: json['name'], age: json['age']);
//   }
// }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future getPostApi() async {
    final response = await http.get(
      Uri.parse('http://localhost:3000/persons/1'),
    );

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);

      return data;
    } else {
      throw Exception('Failed to load posts');
    }
  }

  Future createPerson() async {
    final response = await http.post(
      Uri.parse('http://localhost:3000/persons'),
      body: jsonEncode({"name": "ramya", "age": 29}),

      headers: {
        "Content-Type":"application/json"
      }
    );

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);

      print(data);
    } else {
      throw Exception('Failed to load posts');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('API Course')),
      body: Column(
        children: [
          FilledButton(onPressed: createPerson, child: Text("Create Person")),
          FutureBuilder(
            future: getPostApi(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else if (!snapshot.hasData) {
                return const Center(child: Text('No data found.'));
              } else {
                return Column(
                  children: [Center(child: Text(snapshot.data!["name"]))],
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
