import 'package:flutter/material.dart';
import 'package:ecodine/features/recommendations/domain/models/recommendation_model.dart';
import 'package:ecodine/features/orders/data/mock_orders.dart';
import 'package:ecodine/features/orders/presentation/screens/success_screen.dart';
import 'package:go_router/go_router.dart';

class PaymentScreen extends StatelessWidget {
  final List<FoodRecommendation> selectedMeals;
  const PaymentScreen({Key? key, required this.selectedMeals}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final subtotal = selectedMeals.fold<double>(0, (sum, meal) => sum + meal.price);
    final platformCharges = subtotal * 0.05;
    final total = subtotal + platformCharges;
    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Review your order:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: selectedMeals.length,
                itemBuilder: (context, index) {
                  final meal = selectedMeals[index];
                  return ListTile(
                    title: Text(meal.name),
                    trailing: Text('₹${meal.price.toStringAsFixed(0)}'),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Text('Subtotal: ₹${subtotal.toStringAsFixed(0)}', style: const TextStyle(fontSize: 16)),
            Text('Platform Charges (5%): ₹${platformCharges.toStringAsFixed(0)}', style: const TextStyle(fontSize: 16, color: Colors.orange)),
            Text('Total: ₹${total.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  MockOrders().addOrder(selectedMeals);
                  context.go('/order-success');
                },
                child: const Text('Pay & Place Order'),
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
} 