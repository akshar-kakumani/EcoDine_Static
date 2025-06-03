import 'package:flutter/material.dart';
import 'package:ecodine/features/recommendations/domain/models/recommendation_model.dart';
import 'package:ecodine/features/orders/data/mock_orders.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({Key? key}) : super(key: key);

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    setState(() {}); // Refresh when coming back
  }

  @override
  Widget build(BuildContext context) {
    final orders = MockOrders().orders;
    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: orders.isEmpty
          ? const Center(child: Text('No orders yet.'))
          : ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                final subtotal = order.fold<double>(0, (sum, meal) => sum + meal.price);
                final platformCharges = subtotal * 0.05;
                final total = subtotal + platformCharges;
                return Card(
                  margin: const EdgeInsets.all(12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Order #${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        ...order.map((meal) => Text(meal.name)).toList(),
                        const SizedBox(height: 8),
                        Text('Subtotal: ₹${subtotal.toStringAsFixed(0)}', style: const TextStyle(fontSize: 16)),
                        Text('Platform Charges (5%): ₹${platformCharges.toStringAsFixed(0)}', style: const TextStyle(fontSize: 16, color: Colors.orange)),
                        Text('Total: ₹${total.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
} 