import 'package:flutter/material.dart';

Widget buildShopResults() {
  return GridView.count(
    crossAxisCount: 2,
    padding: const EdgeInsets.all(16),
    mainAxisSpacing: 16,
    crossAxisSpacing: 16,
    childAspectRatio: 0.6,
    children: [
      _buildProductCard(
        name: 'iPhone 15',
        price: '58,999 EGP',
        originalPrice: '63,300',
        discount: '7% OFF',
        color: Colors.blue.shade50,
      ),
      _buildProductCard(
        name: 'iPhone 16',
        price: '52,499 EGP',
        originalPrice: '53,500',
        discount: '2% OFF',
        color: Colors.blue.shade200,
      ),
      _buildProductCard(
        name: 'iPhone 17',
        price: '62,500 EGP',
        color: Colors.grey.shade300,
      ),
      _buildProductCard(
        name: 'iPhone Air',
        price: '78,999 EGP',
        color: Colors.grey.shade100,
      ),
    ],
  );
}

Widget _buildProductCard({
  required String name,
  required String price,
  String? originalPrice,
  String? discount,
  required Color color,
}) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
            ),
            child: Center(
              child: Icon(Icons.phone_iphone, size: 80, color: Colors.black),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                price,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (originalPrice != null && discount != null) ...[
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      originalPrice,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      discount,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    ),
  );
}
