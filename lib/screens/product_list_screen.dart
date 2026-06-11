import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/product.dart';
import '../widgets/category_chip.dart';
import '../widgets/product_card.dart';

// SYNTAX: StatefulWidget means this widget can maintain and update its own internal state.
class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  // TECHNICAL LOGIC: State classes handle the mutable data and the build method.
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  // BUSINESS LOGIC & STATE:
  // `products` holds the master list from the database/JSON.
  // `filteredProducts` holds the current subset shown to the user.
  // `searchQuery` and `selectedCategory` track user input.
  List<Product> products = [];
  List<Product> filteredProducts = [];
  String searchQuery = "";
  String selectedCategory = "All";

  @override
  // TECHNICAL LOGIC: initState runs exactly once when the widget is inserted into the tree.
  void initState() {
    super.initState();
    // TECHNICAL LOGIC: Begin an async operation to load local JSON data. 
    loadProducts();
  }

  // SYNTAX: `Future` represents an asynchronous operation. `async/await` lets us wait 
  // for I/O operations without freezing the main UI thread.
  Future<void> loadProducts() async {
    // TECHNICAL LOGIC: loadString reads the text from the bundled file path defined in pubspec.
    final String response = await rootBundle.loadString('lib/assets/products.json');
    // TECHNICAL LOGIC: json.decode parses the raw string into a Dart Map structure.
    final data = json.decode(response);
    final List<dynamic> productList = data['products'];

    // TECHNICAL LOGIC: setState tells Flutter to re-run the build() method because data changed.
    setState(() {
      // TECHNICAL LOGIC: Maps raw dynamic List items into strongly-typed Product objects.
      products = productList.map((json) => Product.fromJson(json)).toList();
    });

    // BUSINESS LOGIC: Immediately apply default filters (which is "All") upon load completion.
    filterProducts();
  }

  // BUSINESS LOGIC: Determines which products should be visible to the user.
  void filterProducts() {
    setState(() {
      filteredProducts = products.where((product) {
        // BUSINESS LOGIC: Case-insensitive search match for product names.
        final matchesSearch = product.name.toLowerCase().contains(searchQuery.toLowerCase());
        
        // BUSINESS LOGIC: Show everything if "All" is selected, else match exact category.
        final matchesCategory = selectedCategory == "All" ||
            product.productType.toLowerCase() == selectedCategory.toLowerCase();
        
        // TECHNICAL LOGIC: AND condition - must pass both filters to appear in the UI list.
        return matchesSearch && matchesCategory;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    // TECHNICAL LOGIC: Scaffold provides the base page layout structure (AppBars, background).
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gadgets Store", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: const [
          IconButton(onPressed: null, icon: Icon(Icons.shopping_cart)),
        ],
      ),
      // TECHNICAL LOGIC: Column stacks children vertically from top to bottom.
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              // TECHNICAL/BUSINESS LOGIC: Trigger filter whenever user types.
              onChanged: (value) {
                searchQuery = value;
                filterProducts();
              },
              decoration: InputDecoration(
                hintText: "Search products...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
          ),

          // Categories horizontal list
          SizedBox(
            height: 50,
            // TECHNICAL LOGIC: ListView allows horizontal scrolling when chips exceed screen width.
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                // BUSINESS LOGIC: The chip updates the selected text, and filterProducts triggers UI rebuild.
                CategoryChip(
                  label: "All",
                  isSelected: selectedCategory == "All",
                  onSelected: () {
                    selectedCategory = "All";
                    filterProducts();
                  },
                ),
                CategoryChip(
                  label: "Electronics",
                  isSelected: selectedCategory == "Electronics",
                  onSelected: () {
                    selectedCategory = "Electronics";
                    filterProducts();
                  },
                ),
                CategoryChip(
                  label: "Fashion",
                  isSelected: selectedCategory == "Fashion",
                  onSelected: () {
                    selectedCategory = "Fashion";
                    filterProducts();
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Responsive Grid
          // TECHNICAL LOGIC: Expanded forces the grid to take up ALL remaining vertical space in the Column.
          Expanded(
            // TECHNICAL LOGIC: LayoutBuilder provides the constraints (width) of the parent box,
            // which enables responsive layout breakpoints for Web/Desktop vs Mobile.
            child: LayoutBuilder(
              builder: (context, constraints) {
                // BUSINESS LOGIC: Determine number of columns based on screen breakpoint limits.
                int crossAxisCount = constraints.maxWidth > 1200
                    ? 5
                    : constraints.maxWidth > 900
                        ? 4
                        : constraints.maxWidth > 600
                            ? 3
                            : 2;

                // TECHNICAL LOGIC: GridView.builder lazily builds items only as they scroll into view,
                // which is much better for RAM performance than rendering a 1000-item grid at once.
                return GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    childAspectRatio: 0.75, // Ratio handles image chunk vs text chunk scaling.
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: filteredProducts.length,
                  itemBuilder: (context, index) {
                    return ProductCard(product: filteredProducts[index]);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}