import 'package:api_crude/models/author.dart';
import 'package:api_crude/screens/author_details.dart';
import 'package:flutter/material.dart';

class ListAuthor extends StatelessWidget {
  const ListAuthor({super.key, required this.author});
  final Author author;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0),
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AuthorDetails(author: author),
          ),
        ),
        child: Card(
          margin: EdgeInsets.all(4.0),
          child: ListTile(
            title: Text(
              author.name.split(' ').take(3).join(' '),
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
            ),
          ),
        ),
      ),
    );
  }
}
