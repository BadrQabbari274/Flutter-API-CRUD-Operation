// import 'package:api_crude/models/author.dart';
// import 'package:api_crude/models/product.dart';
// import 'package:api_crude/utils/Apihelper.dart';
// import 'package:api_crude/widgets/list_author.dart';
// import 'package:api_crude/widgets/list_item.dart';
// import 'package:flutter/material.dart';

// class SecondHomeScreen extends StatefulWidget {
//   const SecondHomeScreen({super.key});

//   @override
//   State<SecondHomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<SecondHomeScreen> {
//   late Future<List<Author>> _ourAuhors;

//   @override
//   void initState() {
//     super.initState();
//     _ourAuhors = ApiHelper.getAuthors();
//   }

//   final int _id = 0;
//   String _name = '';

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('My Store')),
//       body: FutureBuilder(
//         future: _ourAuhors,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(child: CircularProgressIndicator.adaptive());
//           } else if (snapshot.hasError) {
//             return Center(child: Text(snapshot.error.toString()));
//           } else if (snapshot.hasData) {
//             var data = snapshot.data!;
//             return ListView.builder(
//               itemCount: data.length,
//               itemBuilder: (context, index) {
//                 return ListAuthor(author: data[index]);
//               },
//             );
//           } else {
//             return Center(child: Text('Error Occured'));
//           }
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => _showMyBottomSheet(context),
//         child: Icon(Icons.add),
//       ),
//     );
//   }

//   void _showMyBottomSheet(BuildContext context) {
//     final _formKey = GlobalKey<FormState>();

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       builder: (BuildContext context) {
//         return Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Center(
//             child: Column(
//               children: [
//                 FittedBox(
//                   child: Text(
//                     'Add New Author',
//                     textAlign: TextAlign.center,
//                     style: TextStyle(fontSize: 24, letterSpacing: 24),
//                   ),
//                 ),
//                 SizedBox(height: 24),
//                 Form(
//                   key: _formKey,
//                   autovalidateMode: AutovalidateMode.onUserInteraction,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       TextFormField(
//                         decoration: const InputDecoration(
//                           border: OutlineInputBorder(),
//                           labelText: 'Name',
//                           hintText: 'Enter Product Name',
//                         ),
//                         keyboardType: TextInputType.text,
//                         validator: (value) {
//                           if (value == null || value.isEmpty) {
//                             return 'Please enter the name';
//                           }
//                           return null;
//                         },
//                         onSaved: (value) {
//                           _name = value ?? '';
//                         },
//                       ),
//                       SizedBox(height: 36.0),
//                       Center(
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                           children: [
//                             ElevatedButton(
//                               onPressed: () {
//                                 if (_formKey.currentState!.validate()) {
//                                   _formKey.currentState!.save();

//                                   var name = Author(
//                                     id: _id,
//                                     name: _name,
//                                   );

//                                   _addAuthor(name);
//                                   // You can now use _email and _password for further processing
//                                 }
//                               },
//                               child: const Text('Save'),
//                             ),

//                             ElevatedButton(
//                               onPressed: () => Navigator.of(context).pop(),
//                               child: Text('Cancel'),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   void _addAuthor(Author author) async {
//     // Call the function
//     await ApiHelper.addAuthor(author);

//     _ourAuhors = ApiHelper.getAuthors();

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         behavior: SnackBarBehavior.floating,
//         content: Text('Author added successfully'),
//       ),
//     );

//     Navigator.of(
//       context
//     ).pop();
//   }
// }
