class Product {
  // SYNTAX: `final` means these values cannot be modified once the object is constructed.
  // TECHNICAL LOGIC: Making model fields final prevents accidental state mutation bugs.
  // BUSINESS LOGIC: These fields represent the distinct attributes of an e-commerce item 
  // needed to display and filter products properly in the UI.
  final String name;
  final double price;
  final String image;
  final double rating;
  final int reviews;
  final String productType;

  // SYNTAX: Constructor uses named parameters. `required` enforces that callers 
  // must provide these arguments, preventing null errors at runtime.
  Product({
    required this.name,
    required this.price,
    required this.image,
    required this.rating,
    required this.reviews,
    required this.productType,
  });

  // SYNTAX: `factory` constructors allow returning a new instance (or an existing one).
  // TECHNICAL LOGIC: This is the standard Dart pattern for parsing raw JSON Maps 
  // into structured, strongly-typed model objects.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: json['name'],
      // TECHNICAL LOGIC: .toDouble() ensures that integers from JSON (like "39")
      // don't crash the app when Dart expects a double (like "39.0").
      price: json['price'].toDouble(),
      image: json['image'],
      rating: json['rating'].toDouble(),
      reviews: json['reviews'],
      // BUSINESS LOGIC: We fallback `?? 'electronics'` in case the backend/JSON 
      // is missing the product_type, ensuring filtering still fundamentally works 
      // without throwing null pointer exceptions.
      productType: (json['product_type'] ?? 'electronics').toString(),
    );
  }
}