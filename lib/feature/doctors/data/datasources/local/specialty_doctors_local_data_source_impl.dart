import 'package:medical_app/core/constants/cache_keys.dart';
import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/services/local_storage_service/local_storage_service.dart';
import 'package:medical_app/feature/doctors/data/datasources/local/specialty_doctors_local_data_source.dart';

class SpecialtyDoctorsLocalDataSourceImpl
    implements SpecialtyDoctorsLocalDataSource {
  final LocalStorageService _localStorageService;

  SpecialtyDoctorsLocalDataSourceImpl(this._localStorageService);

  String _getCacheKey(String specialtyId) {
    return '${CacheKeys.specialtyDoctors}_$specialtyId';
  }

  @override
  Future<void> cacheDoctors(
    String specialtyId,
    List<Map<String, dynamic>> doctors,
  ) async {
    try {
      await _localStorageService.saveData(
        key: _getCacheKey(specialtyId),
        data: doctors,
      );
    } catch (e) {
      throw CacheException(
        'Failed to cache specialty doctors: ${e.toString()}',
      );
    }
  }

  @override
  Future<List<Map<String, dynamic>>?> getCachedDoctors(
    String specialtyId,
  ) async {
    try {
      return await _localStorageService.getData(_getCacheKey(specialtyId));
    } catch (e) {
      return null;
    }
  }
}
