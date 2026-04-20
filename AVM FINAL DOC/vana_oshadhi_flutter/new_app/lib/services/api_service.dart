// services/api_service.dart
import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import '../models/plant_model.dart';
import '../utils/app_theme.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  final String _baseUrl = AppConstants.baseUrl;

  // ── Single plant prediction ──
  Future<DetectionResponse> predictPlant(File imageFile) async {
    try {
      final uri = Uri.parse('$_baseUrl${AppConstants.predictEndpoint}');
      final request = http.MultipartRequest('POST', uri);

      request.files.add(await http.MultipartFile.fromPath(
        'image',
        imageFile.path,
        contentType: MediaType('image', 'jpeg'),
      ));

      final streamedResponse = await request.send().timeout(
        const Duration(seconds: 30),
      );
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return DetectionResponse.fromJson(json);
      } else {
        return _errorResponse('Server error: ${response.statusCode}');
      }
    } on SocketException {
      return _errorResponse('No internet or server not running');
    } on HttpException {
      return _errorResponse('Could not connect to server');
    } catch (e) {
      return _errorResponse('Error: $e');
    }
  }

  // ── Multi-plant detection (YOLOv8) ──
  Future<DetectionResponse> predictMultiPlant(File imageFile) async {
    try {
      final uri = Uri.parse('$_baseUrl${AppConstants.multiPredictEndpoint}');
      final request = http.MultipartRequest('POST', uri);

      request.files.add(await http.MultipartFile.fromPath(
        'image',
        imageFile.path,
        contentType: MediaType('image', 'jpeg'),
      ));

      final streamedResponse = await request.send().timeout(
        const Duration(seconds: 45),
      );
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return DetectionResponse.fromJson(json);
      } else {
        return _errorResponse('Server error: ${response.statusCode}');
      }
    } on SocketException {
      return _errorResponse('No internet or server not running');
    } catch (e) {
      return _errorResponse('Error: $e');
    }
  }

  // ── Mock response for UI testing (before model is ready) ──
  Future<DetectionResponse> mockPredict(File imageFile) async {
    await Future.delayed(const Duration(seconds: 2)); // simulate loading
    return DetectionResponse(
      success: true,
      totalDetected: 3,
      message: 'Mock detection successful',
      plants: [
        PlantResult(
          name: 'Tulasi',
          scientificName: 'Ocimum tenuiflorum',
          nameTamil: 'துளசி',
          nameHindi: 'तुलसी',
          confidence: 0.97,
          medicinalUses: ['Cold & Cough', 'Fever', 'Immunity', 'Stress relief'],
          diseases: ['Respiratory infections', 'Headache', 'Diabetes'],
          similarPlants: ['Mint', 'Lemon Basil', 'Thai Basil'],
          description:
              'Holy Basil is a sacred plant in India with powerful medicinal properties. Used in Ayurvedic medicine for centuries.',
        ),
        PlantResult(
          name: 'Neem',
          scientificName: 'Azadirachta indica',
          nameTamil: 'வேம்பு',
          nameHindi: 'नीम',
          confidence: 0.91,
          medicinalUses: ['Skin diseases', 'Antibacterial', 'Dental health'],
          diseases: ['Malaria', 'Skin infections', 'Diabetes'],
          similarPlants: ['Curry leaf', 'Mahogany'],
          description:
              'Known as the village pharmacy of India. Every part of the Neem tree has medicinal value.',
        ),
        PlantResult(
          name: 'Aloe Vera',
          scientificName: 'Aloe barbadensis miller',
          nameTamil: 'கற்றாழை',
          nameHindi: 'घृतकुमारी',
          confidence: 0.88,
          medicinalUses: ['Skin healing', 'Digestion', 'Burns'],
          diseases: ['Sunburn', 'Constipation', 'Acne'],
          similarPlants: ['Agave', 'Haworthia'],
          description:
              'Aloe Vera gel is widely used for skin care and digestive health across the world.',
        ),
      ],
    );
  }

  DetectionResponse _errorResponse(String msg) => DetectionResponse(
        success: false,
        plants: [],
        message: msg,
        totalDetected: 0,
      );
}
