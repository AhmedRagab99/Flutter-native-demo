import 'package:flutter/material.dart';
import 'package:flutter_module_test/TrendingChip.dart';
import 'QuikItemAccess.dart';

Widget buildDefaultProductServices(
  BuildContext context,
  TextEditingController searchController,
) {
  return SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'What are you searching for?',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.14,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              buildQuickAccessItem(
                icon: Image.asset(
                  'assets/vodafone_logo.png',
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.sim_card,
                    size: 32,
                    color: Color(0xFFE60000),
                  ),
                ),
                label: 'Vodafone C...',
                searchController: searchController,
              ),
              buildQuickAccessItem(
                icon: const Icon(
                  Icons.receipt_long,
                  size: 32,
                  color: Color(0xFFE60000),
                ),
                label: 'Pay Bill',
                searchController: searchController,
              ),
              buildQuickAccessItem(
                icon: const Icon(
                  Icons.local_offer,
                  size: 32,
                  color: Color(0xFFE60000),
                ),
                label: 'Offers',
                searchController: searchController,
              ),
              buildQuickAccessItem(
                icon: const Icon(
                  Icons.stars,
                  size: 32,
                  color: Color(0xFFE60000),
                ),
                label: 'My Points',
                searchController: searchController,
              ),
              buildQuickAccessItem(
                icon: const Icon(
                  Icons.router,
                  size: 32,
                  color: Color(0xFFE60000),
                ),
                label: 'DSL',
                searchController: searchController,
              ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'Trending Searches',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        _buildTrendingListView(searchController),
      ],
    ),
  );
}

Widget _buildTrendingListView(TextEditingController searchController) {
  return ListView(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    children: [
      buildTrendingChip([
        'Recharge',
        'Balance',
        'Vodafone Cash',
        'Offers',
        'DSL',
      ], searchController: searchController),
    ],
  );
}
