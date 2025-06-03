class User {
  final String id;
  String name;
  String email;
  String? profilePictureUrl;
  double weight; // in kg
  double height; // in cm
  String activityLevel; // 'Sedentary', 'Lightly Active', 'Moderately Active', 'Very Active'
  int sustainabilityScore;
  List<String> dietaryPreferences;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.profilePictureUrl,
    this.weight = 70.0,
    this.height = 170.0,
    this.activityLevel = 'Moderately Active',
    this.sustainabilityScore = 0,
    List<String>? dietaryPreferences,
  }) : dietaryPreferences = dietaryPreferences ?? [];

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'profilePictureUrl': profilePictureUrl,
      'weight': weight,
      'height': height,
      'activityLevel': activityLevel,
      'sustainabilityScore': sustainabilityScore,
      'dietaryPreferences': dietaryPreferences,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      profilePictureUrl: json['profilePictureUrl'],
      weight: json['weight']?.toDouble() ?? 70.0,
      height: json['height']?.toDouble() ?? 170.0,
      activityLevel: json['activityLevel'] ?? 'Moderately Active',
      sustainabilityScore: json['sustainabilityScore'] ?? 0,
      dietaryPreferences: List<String>.from(json['dietaryPreferences'] ?? []),
    );
  }

  User copyWith({
    String? name,
    String? email,
    String? profilePictureUrl,
    double? weight,
    double? height,
    String? activityLevel,
    int? sustainabilityScore,
    List<String>? dietaryPreferences,
  }) {
    return User(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      profilePictureUrl: profilePictureUrl ?? this.profilePictureUrl,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      activityLevel: activityLevel ?? this.activityLevel,
      sustainabilityScore: sustainabilityScore ?? this.sustainabilityScore,
      dietaryPreferences: dietaryPreferences ?? this.dietaryPreferences,
    );
  }
} 