import 'package:flutter/material.dart';
import '../models/product.dart';

// SYNTAX: StatelessWidget represents a UI component that relies purely on input data.
class ProductCard extends StatelessWidget {
  final Product product;

  // SYNTAX: `required this.product` forces the parent widget to pass a Product object.
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    // TECHNICAL LOGIC: Card adds Material design depth (shadow) and rounded corners.
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      // TECHNICAL LOGIC: hardEdge ensures the image inside doesn't spill over the rounded corners.
      clipBehavior: Clip.hardEdge,
      // TECHNICAL LOGIC: Column lays out the image top, text bottom.
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // TECHNICAL LOGIC: Expanded tells the image container to fill all remaining vertical space
          // before rendering the fixed-height text block below it.
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                // TECHNICAL/BUSINESS LOGIC: NetworkImage downloads from URLs. cover ensures
                // the photo is scaled to fill the entire square without distortion.
                image: DecorationImage(
                  image: NetworkImage(product.image),
                  fit: BoxFit.cover,
                ),
              ),
              // TECHNICAL LOGIC: Align anchors a child widget to a specific spot (Top Right here).
              child: Align(
                alignment: Alignment.topRight,
                child: Container(
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  // BUSINESS LOGIC: Simple overlay pill showing the item's star rating.
                  child: Row(
                    mainAxisSize: MainAxisSize.min, // Don't let the row expand to full width.
                    children: [
                      const Icon(Icons.star, size: 16, color: Colors.amber),
                      // SYNTAX: String interpolation ($) injects the dart variable directly.
                      Text(" ${product.rating}"),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 2,
                  // TECHNICAL/BUSINESS LOGIC: Ellipsis cuts off long titles like "Super..." instead of overflowing.
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8), // Simple spacer
                // TECHNICAL LOGIC: Row lays elements out horizontally.
                Row(
                  // TECHNICAL LOGIC: spaceBetween pushes the price to the far left, reviews to far right.
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      // SYNTAX & TECHNICAL LOGIC: \$ prints a literal dollar sign, 
                      // ${} evaluates code. toStringAsFixed(0) formats 29.0 to just 29.
                      "\$${product.price.toStringAsFixed(0)}",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                    Text(
                      "${product.reviews} reviews",
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}