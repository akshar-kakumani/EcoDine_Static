import 'package:flutter/material.dart';
import '../../data/mock_recommendations.dart';
import '../../domain/models/recommendation_model.dart';
import '../widgets/recommendation_card.dart';
import '../../../profile/presentation/screens/profile_screen.dart';
import '../../../../core/services/location_service.dart';
import 'package:geolocator/geolocator.dart';

class RecommendationsScreen extends StatefulWidget {
  const RecommendationsScreen({Key? key}) : super(key: key);

  @override
  State<RecommendationsScreen> createState() => _RecommendationsScreenState();
}

class _RecommendationsScreenState extends State<RecommendationsScreen> {
  List<FoodRecommendation> _recommendations = [];
  String _selectedFilter = 'All';
  Position? _userPosition;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _initLocationAndRecommendations();
  }

  Future<void> _initLocationAndRecommendations() async {
    setState(() { _loading = true; });
    _userPosition = await LocationService.getCurrentLocation();
    _loadRecommendations();
    setState(() { _loading = false; });
  }

  void _loadRecommendations() {
    final prefs = ProfileScreen.selectedPreferences;
    List<FoodRecommendation> recs;
    switch (_selectedFilter) {
      case 'Budget Friendly':
        recs = MockRecommendations.getBudgetFriendlyRecommendations();
        break;
      case 'Sustainable':
        recs = MockRecommendations.getSustainableRecommendations();
        break;
      case 'Adult':
        recs = MockRecommendations.getRecommendationsByAge('Adult');
        break;
      default:
        recs = MockRecommendations.getRecommendations();
    }
    // Filter by dietary preferences
    if (prefs.isNotEmpty) {
      recs = recs.where((meal) => meal.dietaryTags.any((tag) => prefs.contains(tag))).toList();
    }
    // Sort by distance if user location is available
    if (_userPosition != null) {
      recs = recs.where((rec) {
        final dist = Geolocator.distanceBetween(
          _userPosition!.latitude, _userPosition!.longitude, rec.latitude, rec.longitude);
        return dist <= 3000.0;
      }).toList();
      recs.sort((a, b) {
        final da = Geolocator.distanceBetween(
          _userPosition!.latitude, _userPosition!.longitude, a.latitude, a.longitude);
        final db = Geolocator.distanceBetween(
          _userPosition!.latitude, _userPosition!.longitude, b.latitude, b.longitude);
        return da.compareTo(db);
      });
    }
    setState(() {
      _recommendations = recs;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Recommendations'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  child: const Text(
                    'Personalized recommendations based on your preferences and dietary needs',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _recommendations.length,
                    itemBuilder: (context, index) {
                      final recommendation = _recommendations[index];
                      double? distanceKm;
                      if (_userPosition != null) {
                        distanceKm = Geolocator.distanceBetween(
                          _userPosition!.latitude, _userPosition!.longitude,
                          recommendation.latitude, recommendation.longitude
                        ) / 1000.0;
                      }
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: RecommendationCard(
                          recommendation: recommendation,
                          onTap: () => _showRecommendationDetails(recommendation),
                          distanceKm: distanceKm,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Filter Recommendations'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildFilterOption('All'),
              _buildFilterOption('Budget Friendly'),
              _buildFilterOption('Sustainable'),
              _buildFilterOption('Adult'),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterOption(String filter) {
    return ListTile(
      title: Text(filter),
      trailing: _selectedFilter == filter
          ? const Icon(Icons.check, color: Colors.green)
          : null,
      onTap: () {
        setState(() {
          _selectedFilter = filter;
        });
        _loadRecommendations();
        Navigator.pop(context);
      },
    );
  }

  void _showRecommendationDetails(FoodRecommendation recommendation) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.7,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (context, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        recommendation.imageUrl,
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 200,
                            color: Colors.grey[300],
                            child: const Icon(Icons.restaurant, size: 50),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      recommendation.name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      recommendation.description,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildInfoRow('Price', '\$${recommendation.price.toStringAsFixed(2)}'),
                    _buildInfoRow('Rating', '${recommendation.rating} ⭐'),
                    _buildInfoRow('Cuisine', recommendation.cuisine),
                    _buildInfoRow('Sustainability', recommendation.sustainability),
                    _buildInfoRow('Carbon Footprint', '${recommendation.carbonFootprint} kg CO₂'),
                    const SizedBox(height: 16),
                    const Text(
                      'Nutritional Information',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildNutritionalInfo(recommendation.nutritionalInfo),
                    const SizedBox(height: 16),
                    const Text(
                      'Dietary Tags',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: recommendation.dietaryTags.map((tag) {
                        return Chip(
                          label: Text(tag),
                          backgroundColor: Colors.blue[50],
                          labelStyle: TextStyle(color: Colors.blue[700]),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          // TODO: Implement order functionality
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Order Now',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNutritionalInfo(Map<String, dynamic> info) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _buildNutritionalRow('Calories', '${info['calories']} kcal'),
          const Divider(),
          _buildNutritionalRow('Protein', '${info['protein']}g'),
          const Divider(),
          _buildNutritionalRow('Carbs', '${info['carbs']}g'),
          const Divider(),
          _buildNutritionalRow('Fats', '${info['fats']}g'),
        ],
      ),
    );
  }

  Widget _buildNutritionalRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
} 