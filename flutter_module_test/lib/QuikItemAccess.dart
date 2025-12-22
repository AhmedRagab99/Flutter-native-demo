import 'package:flutter/material.dart';

Widget buildQuickAccessItem({
  required Widget icon,
  required String label,
  required TextEditingController searchController,
}) {
  return Container(
    width: 100,
    margin: const EdgeInsets.only(right: 12),
    child: Column(
      children: [
        GestureDetector(
          onTap: () {
            searchController.text = label;
          },
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: const Color(0xFFFFE5E5),
              shape: BoxShape.circle,
            ),
            child: Center(child: icon),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 13, color: Colors.black),
        ),
      ],
    ),
  );
}
