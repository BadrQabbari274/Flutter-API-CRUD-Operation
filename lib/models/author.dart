class Author {
  final int id;
  final String name; //This should likely be a List<String> if handling multiple images


  // Constructor
  Author({
    required this.id,
    required this.name
  });

  // Factory method to create a Product object from a JSON map
  factory Author.fromJson(Map<String, dynamic> json) {
    return Author(
      id: json['id'] as int,
      name: json['name'] as String,// Or handle List<String> here
    );
  }

  // Method to convert a Product object to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'name': name,
    };
  }

  @override
  String toString() {
    return 'Author(id: $id, name: $name)';
  }
}
