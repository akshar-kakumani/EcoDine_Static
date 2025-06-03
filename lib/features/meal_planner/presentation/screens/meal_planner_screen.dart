import 'package:flutter/material.dart';
import '../../../recommendations/data/mock_recommendations.dart';
import '../../../recommendations/domain/models/recommendation_model.dart';
import '../../../recommendations/presentation/widgets/recommendation_card.dart';
import 'package:go_router/go_router.dart';
import '../../../profile/presentation/screens/profile_screen.dart';

class MealPlannerScreen extends StatefulWidget {
  const MealPlannerScreen({Key? key}) : super(key: key);

  @override
  State<MealPlannerScreen> createState() => _MealPlannerScreenState();
}

class _MealPlannerScreenState extends State<MealPlannerScreen> {
  double _budget = 200.0;
  final TextEditingController _budgetController = TextEditingController(text: '200.0');
  List<FoodRecommendation> _filteredMeals = [];
  final List<FoodRecommendation> _selectedMeals = [];
  String _selectedAgeGroup = 'Adult';
  final Map<String, String> _ageTips = {
    'Children': 'Calcium and iron are important for growing kids.',
    'Teen': 'High protein and iron support rapid growth in teens.',
    'Adult': 'Balanced diet with fiber and protein is key for adults.',
    'Senior': 'Focus on calcium, vitamin D, and easy-to-digest foods.',
  };
  final List<String> _ageGroups = ['Children', 'Teen', 'Adult', 'Senior'];

  @override
  void initState() {
    super.initState();
    _budgetController.text = _budget.toStringAsFixed(0);
    _filterMeals();
  }

  @override
  void dispose() {
    _budgetController.dispose();
    super.dispose();
  }

  void _filterMeals() {
    final allMeals = MockRecommendations.getRecommendations();
    final prefs = ProfileScreen.selectedPreferences;
    setState(() {
      _filteredMeals = allMeals.where((meal) => 
        meal.price <= _budget && 
        (meal.ageGroup == _selectedAgeGroup || meal.ageGroup == 'All Ages') &&
        (prefs.isEmpty || meal.dietaryTags.any((tag) => prefs.contains(tag)))
      ).toList();
      _selectedMeals.removeWhere((meal) => !_filteredMeals.contains(meal));
    });
  }

  double get _selectedTotalPrice => _selectedMeals.fold(0, (sum, meal) => sum + meal.price);
  int get _selectedTotalCalories => _selectedMeals.fold(0, (sum, meal) => sum + (meal.nutritionalInfo['calories'] as int));
  int get _selectedTotalProtein => _selectedMeals.fold(0, (sum, meal) => sum + (meal.nutritionalInfo['protein'] as int));
  int get _selectedTotalCarbs => _selectedMeals.fold(0, (sum, meal) => sum + (meal.nutritionalInfo['carbs'] as int));
  int get _selectedTotalFats => _selectedMeals.fold(0, (sum, meal) => sum + (meal.nutritionalInfo['fats'] as int));

  void _resetSelection() {
    setState(() {
      _selectedMeals.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal Planner'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Reset Selection',
            onPressed: _resetSelection,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Set your budget and select meals that fit!\n(You can select multiple meals)',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Text('Budget: ', style: TextStyle(fontSize: 16)),
                Expanded(
                  child: Slider(
                    value: _budget,
                    min: 50,
                    max: 1000,
                    divisions: 95,
                    label: '₹${_budget.toStringAsFixed(0)}',
                    onChanged: (value) {
                      setState(() {
                        _budget = value;
                        _budgetController.text = _budget.toStringAsFixed(0);
                      });
                      _filterMeals();
                    },
                  ),
                ),
                SizedBox(
                  width: 80,
                  child: TextField(
                    controller: _budgetController,
                    keyboardType: TextInputType.numberWithOptions(decimal: false),
                    decoration: const InputDecoration(
                      prefixText: '₹',
                      border: OutlineInputBorder(),
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    ),
                    onChanged: (value) {
                      final parsed = double.tryParse(value);
                      if (parsed != null && parsed >= 50 && parsed <= 1000) {
                        setState(() {
                          _budget = parsed;
                        });
                        _filterMeals();
                      }
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('Selected Total: ₹${_selectedTotalPrice.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
            if (_selectedTotalPrice > _budget)
              const Text('Over budget!', style: TextStyle(color: Colors.red)),
            const SizedBox(height: 8),
            if (_selectedMeals.isNotEmpty)
              Card(
                color: Colors.blue[50],
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Selected Meal Plan Nutrition:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                      Text('Calories: $_selectedTotalCalories kcal', style: const TextStyle(color: Colors.black)),
                      Text('Protein: $_selectedTotalProtein g', style: const TextStyle(color: Colors.black)),
                      Text('Carbs: $_selectedTotalCarbs g', style: const TextStyle(color: Colors.black)),
                      Text('Fats: $_selectedTotalFats g', style: const TextStyle(color: Colors.black)),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 8),
            Expanded(
              child: _filteredMeals.isEmpty
                  ? const Center(child: Text('No meals found within your budget.'))
                  : ListView.builder(
                      itemCount: _filteredMeals.length,
                      itemBuilder: (context, index) {
                        final meal = _filteredMeals[index];
                        final isSelected = _selectedMeals.contains(meal);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: Stack(
                            children: [
                              RecommendationCard(recommendation: meal),
                              Positioned(
                                top: 8,
                                right: 8,
                                child: Checkbox(
                                  value: isSelected,
                                  onChanged: (checked) {
                                    setState(() {
                                      if (checked == true) {
                                        if (_selectedTotalPrice + meal.price <= _budget) {
                                          _selectedMeals.add(meal);
                                        }
                                      } else {
                                        _selectedMeals.remove(meal);
                                      }
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.shopping_cart_checkout),
                label: const Text('Order Selected'),
                onPressed: _selectedMeals.isNotEmpty && _selectedTotalPrice <= _budget
                    ? () {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          context.push('/payment', extra: List<FoodRecommendation>.from(_selectedMeals));
                        });
                    }
                    : null,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Age group selector
            Row(
              children: [
                const Text('Age Group: ', style: TextStyle(fontSize: 16)),
                DropdownButton<String>(
                  value: _selectedAgeGroup,
                  items: _ageGroups.map((age) => DropdownMenuItem(
                    value: age,
                    child: Text(age),
                  )).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedAgeGroup = value;
                      });
                      _filterMeals();
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
} 