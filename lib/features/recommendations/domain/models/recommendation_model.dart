class FoodRecommendation {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final double rating;
  final String cuisine;
  final String sustainability;
  final List<String> dietaryTags;
  final Map<String, dynamic> nutritionalInfo;
  final bool isAgeAppropriate;
  final String ageGroup;
  final double carbonFootprint;
  final bool isBudgetFriendly;
  final double latitude;
  final double longitude;

  FoodRecommendation({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.rating,
    required this.cuisine,
    required this.sustainability,
    required this.dietaryTags,
    required this.nutritionalInfo,
    required this.isAgeAppropriate,
    required this.ageGroup,
    required this.carbonFootprint,
    required this.isBudgetFriendly,
    required this.latitude,
    required this.longitude,
  });

  factory FoodRecommendation.fromJson(Map<String, dynamic> json) {
    return FoodRecommendation(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      imageUrl: json['imageUrl'] as String,
      rating: (json['rating'] as num).toDouble(),
      cuisine: json['cuisine'] as String,
      sustainability: json['sustainability'] as String,
      dietaryTags: List<String>.from(json['dietaryTags']),
      nutritionalInfo: json['nutritionalInfo'] as Map<String, dynamic>,
      isAgeAppropriate: json['isAgeAppropriate'] as bool,
      ageGroup: json['ageGroup'] as String,
      carbonFootprint: (json['carbonFootprint'] as num).toDouble(),
      isBudgetFriendly: json['isBudgetFriendly'] as bool,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'rating': rating,
      'cuisine': cuisine,
      'sustainability': sustainability,
      'dietaryTags': dietaryTags,
      'nutritionalInfo': nutritionalInfo,
      'isAgeAppropriate': isAgeAppropriate,
      'ageGroup': ageGroup,
      'carbonFootprint': carbonFootprint,
      'isBudgetFriendly': isBudgetFriendly,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
} 