import 'package:flutter/material.dart';

Widget buildSearchBar({
  required TextEditingController searchController,
  required String searchQuery,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
    ),
    child: Row(
      children: [
        const Icon(Icons.search, color: Colors.grey, size: 28),
        const SizedBox(width: 12),
        Expanded(
          child: TextField(
            controller: searchController,
            style: const TextStyle(fontSize: 16),
            decoration: InputDecoration(
              hintText: 'Search products & services',
              hintStyle: TextStyle(color: Colors.grey.shade400),
              border: InputBorder.none,
              isDense: true,
            ),
          ),
        ),
        if (searchQuery.isNotEmpty)
          IconButton(
            icon: const Icon(Icons.close, color: Colors.grey),
            onPressed: () {
              searchController.clear();
            },
          ),
        IconButton(
          icon: const Icon(Icons.mic, color: Color(0xFFE60000)),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.camera_alt, color: Color(0xFFE60000)),
          onPressed: () {},
        ),
      ],
    ),
  );
}
