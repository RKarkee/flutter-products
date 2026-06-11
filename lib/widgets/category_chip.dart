import 'package:flutter/material.dart';

// BUSINESS LOGIC: A reusable widget representing a tappable category filter.
class CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  // SYNTAX: VoidCallback is a signature for a function that takes no parameters and returns nothing.
  final VoidCallback onSelected;

  const CategoryChip({
    super.key,
    required this.label,
    // SYNTAX: This parameter defaults to false if the parent doesn't provide it.
    this.isSelected = false,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    // TECHNICAL LOGIC: Padding adds space to the right so chips don't touch each other in the row.
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      // TECHNICAL LOGIC: FilterChip is a Material widget natively built for multi-choice or 
      // single-choice filtering tasks.
      child: FilterChip(
        label: Text(label),
        // BUSINESS LOGIC: Determines if the chip shows the active color format.
        selected: isSelected,
        // TECHNICAL LOGIC: `_` ignores the boolean value passed by FilterChip. 
        // We trigger the parent's `onSelected` callback so it can manage its own state.
        onSelected: (_) => onSelected(),
        backgroundColor: Colors.white,
        selectedColor: Colors.deepPurple[100],
      ),
    );
  }
}