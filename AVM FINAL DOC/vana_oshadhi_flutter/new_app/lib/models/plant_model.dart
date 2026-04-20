// models/plant_model.dart

class PlantResult {
  final String name;
  final String scientificName;
  final String nameTamil;
  final String nameHindi;
  final double confidence;
  final List<String> medicinalUses;
  final List<String> diseases;
  final List<String> similarPlants;
  final String description;
  final String imageUrl;

  PlantResult({
    required this.name,
    required this.scientificName,
    required this.nameTamil,
    required this.nameHindi,
    required this.confidence,
    required this.medicinalUses,
    required this.diseases,
    required this.similarPlants,
    required this.description,
    this.imageUrl = '',
  });

  factory PlantResult.fromJson(Map<String, dynamic> json) {
    return PlantResult(
      name: json['name'] ?? '',
      scientificName: json['scientific_name'] ?? '',
      nameTamil: json['name_tamil'] ?? '',
      nameHindi: json['name_hindi'] ?? '',
      confidence: (json['confidence'] ?? 0.0).toDouble(),
      medicinalUses: List<String>.from(json['medicinal_uses'] ?? []),
      diseases: List<String>.from(json['diseases'] ?? []),
      similarPlants: List<String>.from(json['similar_plants'] ?? []),
      description: json['description'] ?? '',
      imageUrl: json['image_url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'scientific_name': scientificName,
        'name_tamil': nameTamil,
        'name_hindi': nameHindi,
        'confidence': confidence,
        'medicinal_uses': medicinalUses,
        'diseases': diseases,
        'similar_plants': similarPlants,
        'description': description,
        'image_url': imageUrl,
      };
}

class DetectionResponse {
  final bool success;
  final List<PlantResult> plants;   // multiple plants in one photo
  final String message;
  final int totalDetected;

  DetectionResponse({
    required this.success,
    required this.plants,
    required this.message,
    required this.totalDetected,
  });

  factory DetectionResponse.fromJson(Map<String, dynamic> json) {
    return DetectionResponse(
      success: json['success'] ?? false,
      plants: (json['plants'] as List<dynamic>? ?? [])
          .map((p) => PlantResult.fromJson(p))
          .toList(),
      message: json['message'] ?? '',
      totalDetected: json['total_detected'] ?? 0,
    );
  }
}
