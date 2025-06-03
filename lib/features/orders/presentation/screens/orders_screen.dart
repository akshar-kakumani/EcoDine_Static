import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  // Mock data for orders
  final List<Map<String, dynamic>> _orders = [
    {
      'orderId': 'ORD001',
      'date': '2023-10-01',
      'status': 'Delivered',
      'items': ['Green Salad', 'Vegan Burger'],
      'total': '₹270',
    },
    {
      'orderId': 'ORD002',
      'date': '2023-10-02',
      'status': 'Processing',
      'items': ['Smoothie Bowl'],
      'total': '₹180',
    },
    {
      'orderId': 'ORD003',
      'date': '2023-10-03',
      'status': 'Cancelled',
      'items': ['Green Salad'],
      'total': '₹120',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders'),
      ),
      body: ListView.builder(
        itemCount: _orders.length,
        itemBuilder: (context, index) {
          final order = _orders[index];
          return _buildOrderItem(order);
        },
      ),
    );
  }

  Widget _buildOrderItem(Map<String, dynamic> order) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: ListTile(
        title: Text(
          'Order ID: ${order['orderId']}',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Date: ${order['date']}'),
            Text('Status: ${order['status']}'),
            Text('Items: ${order['items'].join(', ')}'),
            Text('Total: ${order['total']}'),
          ],
        ),
      ),
    );
  }
} 