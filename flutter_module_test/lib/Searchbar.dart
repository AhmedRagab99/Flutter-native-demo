import 'dart:io';
import 'package:flutter/material.dart';
import 'handlers/ImagePickerSheet.dart';
import 'handlers/SpeechRecognizerHelper.dart';

Widget buildSearchBar({
  required TextEditingController searchController,
  required String searchQuery,
  required Function(File image) onImagePicked,
  required BuildContext context,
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
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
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
          onPressed: () {
            SpeechRecognizerHelper.startListening(
              onResult: (text) {
                searchController.text = text;
              },
              onError: (error) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Speech recognition error: $error")),
                );
              },
            );
          },
        ),
        IconButton(
          icon: const Icon(Icons.camera_alt, color: Color(0xFFE60000)),
          onPressed: () {
            ImagePickerSheet.show(context, (image) {
              onImagePicked(image);
            });
          },
        ),
      ],
    ),
  );
}
