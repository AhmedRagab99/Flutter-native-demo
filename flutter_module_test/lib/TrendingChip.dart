import 'package:flutter/material.dart';

Widget buildTrendingChip(
  List<String> labels, {
  required TextEditingController searchController,
}) {
  return SizedBox(
    height: 44,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      itemCount: labels.length,
      separatorBuilder: (context, index) => const SizedBox(width: 8),
      itemBuilder: (context, index) {
        final label = labels[index];
        return InkWell(
          onTap: () {
            searchController.text = label;
          },
          child: Chip(
            avatar: const Icon(Icons.trending_up, size: 20, color: Colors.grey),
            label: Text(
              label,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
            ),
            backgroundColor: Colors.grey.shade100,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        );
      },
    ),
  );
}
