import 'package:flutter/material.dart';

class EmptyState extends StatelessWidget {
  final VoidCallback onAdd;

  const EmptyState({
    super.key,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.menu_book_outlined,
            size: 80,
          ),
          const SizedBox(height: 20),
          const Text(
            "You haven't saved any words yet.",
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: onAdd,
            child: const Text(
              "Add Your First Word",
            ),
          ),
        ],
      ),
    );
  }
}