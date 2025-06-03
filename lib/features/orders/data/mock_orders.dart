import '../../recommendations/domain/models/recommendation_model.dart';

class MockOrders {
  static final MockOrders _instance = MockOrders._internal();
  factory MockOrders() => _instance;
  MockOrders._internal();

  final List<List<FoodRecommendation>> _orders = [];

  List<List<FoodRecommendation>> get orders => List.unmodifiable(_orders);

  void addOrder(List<FoodRecommendation> order) {
    _orders.add(order);
  }
} 