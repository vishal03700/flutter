import '../models/photo_model.dart';
import '../services/api_service.dart';

class PhotoRepository {
  final ApiService apiService;

  PhotoRepository({required this.apiService});

  Future<List<PhotoModel>> getPhotos({
    int page = 1,
    int limit = 10,
  }) async {
    return await apiService.fetchPhotos(page: page, limit: limit);
  }
}
