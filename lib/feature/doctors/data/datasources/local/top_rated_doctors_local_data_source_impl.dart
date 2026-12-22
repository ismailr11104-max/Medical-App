import 'package:medical_app/core/constants/cache_keys.dart';
import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/services/local_storage_service/local_storage_service.dart';
import 'package:medical_app/feature/doctors/data/datasources/local/top_rated_doctors_local_data_source.dart';

class TopRatedDoctorsLocalDataSourceImpl
    implements TopRatedDoctorsLocalDataSource {
  final LocalStorageService _localStorageService;

  TopRatedDoctorsLocalDataSourceImpl(this._localStorageService);

  @override
  Future<void> cacheTopRatedDoctors(List<Map<String, dynamic>> doctors) async {
    try {
      await _localStorageService.saveData(
        key: CacheKeys.topRatedDoctors,
        data: doctors,
      );
    } catch (e) {
      throw CacheException(
        'Failed to cache top rated doctors: ${e.toString()}',
      );
    }
  }

  @override
  Future<List<Map<String, dynamic>>?> getCachedTopRatedDoctors() async {
    try {
      return await _localStorageService.getData(CacheKeys.topRatedDoctors);
    } catch (e) {
      return null;
    }
  }
}
