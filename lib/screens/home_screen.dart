import 'package:api_crude/models/product.dart';
import 'package:api_crude/utils/Apihelper.dart';
import 'package:api_crude/widgets/list_item.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late int itemCount = 50;
  late AnimationController _controller;

  late List<Animation<Offset>> _scaleList;
  late Future<List<Product>> _ourProducts;



  int getListLenght() {
    int count = 50;
    _ourProducts = ApiHelper.getProducts();
    Future<List<Product>> items = _ourProducts;
    items
        .then((x) {
          count = x.length;
        })
        .catchError((s) {
          count = 50;
        });

    return count;
  }

  @override
  void initState() {
    super.initState();
    _ourProducts = ApiHelper.getProducts();
    itemCount = getListLenght();

    print(itemCount);

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 3000),
    );
    _scaleList = List.generate(itemCount, (index) {
      return Tween<Offset>(begin: Offset(-1, 0), end: Offset.zero).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(
            ((index * 2) * (1 / itemCount)),
            1,
            curve: Curves.easeInOut,
          ),
        ),
      );
    });




    _controller.forward();


  }


  final int _id = 0;
  String _title = '';
  double _price = 0;
  String _description = '';
  String _category = '';
  final String _image =
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8q6wZPYuvZhXPCbo42ZYPzc-N9s4eHmkQvw&s';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Store')),
      body: FutureBuilder(
        future: _ourProducts,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator.adaptive());
          } else if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          } else if (snapshot.hasData) {
            var data = snapshot.data!;
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                return SlideTransition(
                  position: _scaleList[index],
                  child: ListItem(product: data[index]),
                );
              },
            );
          } else {
            return Center(child: Text('Error Occured'));
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showMyBottomSheet(context),
        child: Icon(Icons.add),
      ),
    );
  }

  void _showMyBottomSheet(BuildContext context) {
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Column(
              children: [
                FittedBox(
                  child: Text(
                    'Add New Product',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 24, letterSpacing: 24),
                  ),
                ),
                SizedBox(height: 24),
                Form(
                  key: formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormField(
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'Title',
                          hintText: 'Enter Product Title',
                        ),
                        keyboardType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the title';
                          }
                          return null;
                        },
                        onSaved: (value) {
                          _title = value ?? '';
                        },
                      ),
                      const SizedBox(height: 16.0),
                      TextFormField(
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'Price',
                          hintText: 'Enter Product Price',
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the Price';
                          }
                          return null;
                        },
                        onSaved: (value) {
                          _price = double.tryParse(value.toString()) ?? 0;
                        },
                      ),
                      const SizedBox(height: 16.0),
                      TextFormField(
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'Description',
                          hintText: 'Enter Product Description',
                        ),
                        keyboardType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Product Description';
                          }
                          return null;
                        },
                        onSaved: (value) {
                          _description = value ?? '';
                        },
                      ),
                      const SizedBox(height: 16.0),
                      TextFormField(
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'Category',
                          hintText: 'Enter Product Category',
                        ),
                        keyboardType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Product Category';
                          }
                          return null;
                        },
                        onSaved: (value) {
                          _category = value ?? '';
                        },
                      ),
                      const SizedBox(height: 36.0),
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                if (formKey.currentState!.validate()) {
                                  formKey.currentState!.save();

                                  var product = Product(
                                    id: _id,
                                    title: _title,
                                    price: _price,
                                    description: _description,
                                    category: _category,
                                    image: _image,
                                  );

                                  _addProduct(product);
                                  // You can now use _email and _password for further processing
                                }
                              },
                              child: const Text('Save'),
                            ),

                            ElevatedButton(
                              onPressed: () => Navigator.of(context).pop(),
                              child: Text('Cancel'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _addProduct(Product product) async {
    // Call the function
    await ApiHelper.addProduct(product);

    // _ourProducts = ApiHelper.getProducts();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text('Product added successfully'),
      ),
    );


    Navigator.of(context).pop();
    Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
  }
}
