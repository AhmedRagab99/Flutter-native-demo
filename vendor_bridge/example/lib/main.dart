import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:vendor_bridge/vendor_bridge.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const VodafoneApp());
}

class VodafoneApp extends StatelessWidget {
  const VodafoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vodafone Search',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFFE60000),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      home: const SearchScreen(),
    );
  }
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  late TabController _tabController;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Search',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.black),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildProductServicesTab(),
                _buildEShopTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200),
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.grey, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _searchController,
              style: const TextStyle(fontSize: 16),
              decoration: InputDecoration(
                hintText: 'Search products & services',
                hintStyle: TextStyle(color: Colors.grey.shade400),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
          if (_searchQuery.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.close, color: Colors.grey),
              onPressed: () {
                _searchController.clear();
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

  Widget _buildTabBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200),
        ),
      ),
      child: TabBar(
        controller: _tabController,
        labelColor: Colors.black,
        unselectedLabelColor: Colors.grey,
        labelStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        indicatorColor: const Color(0xFFE60000),
        indicatorWeight: 3,
        tabs: const [
          Tab(text: 'Product & Services'),
          Tab(text: 'E-shop'),
        ],
      ),
    );
  }

  Widget _buildProductServicesTab() {
    if (_searchQuery.isEmpty) {
      return _buildDefaultProductServices();
    } else if (_searchQuery.toLowerCase() == 'recharge') {
      return _buildRechargeResults();
    }
    return _buildDefaultProductServices();
  }

  Widget _buildDefaultProductServices() {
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
            height: 140,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildQuickAccessItem(
                  icon: Image.asset('assets/vodafone_logo.png',
                      errorBuilder: (_, __, ___) => const Icon(
                          Icons.sim_card,
                          size: 32,
                          color: Color(0xFFE60000))),
                  label: 'Vodafone C...',
                ),
                _buildQuickAccessItem(
                  icon: const Icon(Icons.receipt_long,
                      size: 32, color: Color(0xFFE60000)),
                  label: 'Pay Bill',
                ),
                _buildQuickAccessItem(
                  icon: const Icon(Icons.local_offer,
                      size: 32, color: Color(0xFFE60000)),
                  label: 'Offers',
                ),
                _buildQuickAccessItem(
                  icon: const Icon(Icons.stars,
                      size: 32, color: Color(0xFFE60000)),
                  label: 'My Points',
                ),
                _buildQuickAccessItem(
                  icon: const Icon(Icons.router,
                      size: 32, color: Color(0xFFE60000)),
                  label: 'DSL',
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
          _buildTrendingChip('Recharge'),
          _buildTrendingChip('Balance'),
          _buildTrendingChip('DSL'),
        ],
      ),
    );
  }

  Widget _buildQuickAccessItem({required Widget icon, required String label}) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: const Color(0xFFFFE5E5),
              shape: BoxShape.circle,
            ),
            child: Center(child: icon),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendingChip(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: InkWell(
        onTap: () {
          _searchController.text = label;
        },
        child: Row(
          children: [
            const Icon(Icons.trending_up, size: 20, color: Colors.grey),
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRechargeResults() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildRechargeOption(
          icon: Image.asset('assets/home_wireless.png',
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.home, size: 32, color: Color(0xFFE60000))),
          title: 'Home Wireless',
        ),
        _buildRechargeOption(
          icon: const Icon(Icons.people, size: 32, color: Color(0xFFE60000)),
          title: 'Recharge for others',
        ),
        _buildRechargeOption(
          icon: const Icon(Icons.account_balance_wallet,
              size: 32, color: Color(0xFFE60000)),
          title: 'Vodafone Cash',
        ),
      ],
    );
  }

  Widget _buildRechargeOption({required Widget icon, required String title}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 8),
        leading: Container(
          width: 50,
          height: 50,
          decoration: const BoxDecoration(
            color: Color(0xFFFFE5E5),
            shape: BoxShape.circle,
          ),
          child: Center(child: icon),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing:
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: () {},
      ),
    );
  }

  Widget _buildEShopTab() {
    if (_searchQuery.isEmpty) {
      return const Center(
        child: Text('Search for products in E-shop'),
      );
    } else if (_searchQuery.toLowerCase() == 'iphone') {
      return _buildIPhoneResults();
    }
    return const Center(
      child: Text('No results found'),
    );
  }

  Widget _buildIPhoneResults() {
    return GridView.count(
      crossAxisCount: 2,
      padding: const EdgeInsets.all(16),
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 0.7,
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
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(12)),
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
}
