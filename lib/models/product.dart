class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image; // This should likely be a List<String> if handling multiple images


  // Constructor
  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
  });

  // Factory method to create a Product object from a JSON map
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(), // Handle both int and double from JSON
      description: json['description'] as String,
      category: json['category'] as String,
      image: json['image'] as String, // Or handle List<String> here
    );
  }

  // Method to convert a Product object to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'category': category,
      'image': image,
    };
  }

  @override
  String toString() {
    return 'Product(id: $id, title: $title, price: $price, description: $description, categoryId: $category, images: $image)';
  }
}
