import 'package:medical_app/core/constants/cache_keys.dart';
import 'package:medical_app/core/services/local_storage_service/local_storage_service.dart';
import 'package:medical_app/feature/specialties/data/datasources/specialty_local_data_source.dart';

class SpecialtyLocalDataSourceImpl implements SpecialtyLocalDataSource {
  final LocalStorageService _localStorageService;

  SpecialtyLocalDataSourceImpl(this._localStorageService);

  @override
  Future<void> cacheSpecialties(List<Map<String, dynamic>> specialties) {
    return _localStorageService.saveData(
      key: CacheKeys.specialties,
      data: specialties,
    );
  }

  @override
  Future<List<Map<String, dynamic>>?> getCachedSpecialties() {
    return _localStorageService.getData(CacheKeys.specialties);
  }
}
