import 'dart:convert';
import 'package:api_crude/models/author.dart';
import 'package:api_crude/models/product.dart';
import 'package:http/http.dart' as http;
// Make sure to import the Product model you created earlier

class ApiHelper {
  static const String baseUrl = 'https://fakestoreapi.com';
  static const String authorUrl = 'https://192.168.20.44:7183/api/Author';

  // Helper method for GET requests (e.g., fetching a list of products)
  static Future<List<Product>> getProducts() async {
    final uri = Uri.parse('$baseUrl/products');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load products: ${response.statusCode}');
    }
  }

  //  static Future<List<Author>> getAuthors() async {
  //   final uri = Uri.parse('$authorUrl/GetAll');
  //   final response = await http.get(uri);

  //   if (response.statusCode == 200) {
  //     List<dynamic> jsonList = jsonDecode(response.body);
  //     return jsonList.map((json) => Author.fromJson(json)).toList();
  //   } else {
  //     throw Exception('Failed to load Author: ${response.statusCode}');
  //   }
  // }

  // Helper method for POST requests (e.g., adding a new product)
  static Future<Product> addProduct(Product product) async {
    final uri = Uri.parse('$baseUrl/products');

    final response = await http.post(
      uri,
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },

      body: jsonEncode(product.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      
      final jsonResponse = jsonDecode(response.body);
      print(Product.fromJson(jsonResponse));
      return Product.fromJson(jsonResponse);
    } else {
      // If the server did not return a 200/201 response,
      // throw an exception.
      throw Exception('Failed to add product: ${response.statusCode}');
    }
  }

  static Future<Author> addAuthor(Author author) async {
    final uri = Uri.parse('$authorUrl/AddAuthor');

    final response = await http.post(
      uri,
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },

      body: jsonEncode(author.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final jsonResponse = jsonDecode(response.body);
      return Author.fromJson(jsonResponse);
    } else {
      // If the server did not return a 200/201 response,
      // throw an exception.
      throw Exception('Failed to add Author: ${response.statusCode}');
    }
  }
}
