import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/photo_model.dart';
import '../../core/constants/api_constants.dart';

class ApiService {
  Future<List<PhotoModel>> fetchPhotos({
    int page = ApiConstants.defaultPage,
    int limit = ApiConstants.defaultLimit,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.photosEndpoint}?page=$page&limit=$limit'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => PhotoModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load photos: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}
