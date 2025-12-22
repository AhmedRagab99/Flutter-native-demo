import 'package:flutter/material.dart';

Widget _buildRechargeOption({required Widget icon, required String title}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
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
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: Colors.grey,
      ),
      onTap: () {},
    ),
  );
}

Widget buildRechargeResults() {
  return ListView(
    padding: const EdgeInsets.all(16),
    children: [
      _buildRechargeOption(
        icon: Image.asset(
          'assets/home_wireless.png',
          errorBuilder: (_, __, ___) =>
              const Icon(Icons.home, size: 32, color: Color(0xFFE60000)),
        ),
        title: 'Home Wireless',
      ),
      _buildRechargeOption(
        icon: const Icon(Icons.people, size: 32, color: Color(0xFFE60000)),
        title: 'Recharge for others',
      ),
      _buildRechargeOption(
        icon: const Icon(
          Icons.account_balance_wallet,
          size: 32,
          color: Color(0xFFE60000),
        ),
        title: 'Vodafone Cash',
      ),
    ],
  );
}
