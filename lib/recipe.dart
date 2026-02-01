class Recipe {
  final int? id;
  final String name;
  final String details;
  final int prepTime;
  final String nutrition;
  final String? imageBase64; // photo en base64

  Recipe({
    this.id,
    required this.name,
    required this.details,
    required this.prepTime,
    required this.nutrition,
    this.imageBase64,
  });

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'name': name,
      'details': details,
      'prepTime': prepTime,
      'nutrition': nutrition,
      'imageBase64': imageBase64,
    };
  }

  factory Recipe.fromMap(Map<String, Object?> map) {
    return Recipe(
      id: map['id'] as int?,
      name: map['name'] as String,
      details: map['details'] as String,
      prepTime: map['prepTime'] as int,
      nutrition: map['nutrition'] as String,
      imageBase64: map['imageBase64'] as String?,
    );
  }
}
