class Sandwich {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imagepath;

  const Sandwich({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imagepath,
  });

  String get formattedPrice => '£${price.toStringAsFixed(2)}';

  factory Sandwich.fromJson(Map<String, dynamic> json) {
    final String id = json['id'] as String;
    final String name = json['name'] as String;
    final String description = json['description'] as String;
    final num priceNumber = json['price'] as num;
    final double price = priceNumber.toDouble();
    final String imagePath = json['imagePath'] as String;

    return Sandwich(
      id: id,
      name: name,
      description: description,
      price: price,
      imagepath: imagePath,
    );
  }
}
