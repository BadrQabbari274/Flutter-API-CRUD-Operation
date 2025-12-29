import 'package:api_crude/models/author.dart';
import 'package:flutter/material.dart';

class AuthorDetails extends StatelessWidget {
  const AuthorDetails({super.key, required this.author});

  final Author author;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(author.name), centerTitle: true),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Card(
                margin: EdgeInsets.all(8),
                clipBehavior: Clip.hardEdge,
                child: Text(author.name, style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
