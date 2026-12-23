import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/services/local_storage_service/local_storage_keys.dart';
import 'package:medical_app/core/services/local_storage_service/local_storage_service.dart';
import 'package:medical_app/feature/booking/data/datasources/local/booking_local_data_source.dart';

class BookingLocalDataSourceImpl implements BookingLocalDataSource {
  final LocalStorageService _localStorageService;

  BookingLocalDataSourceImpl(this._localStorageService);

  @override
  Future<void> cacheAppointments(
    String patientId,
    List<Map<String, dynamic>> appointments,
  ) async {
    try {
      await _localStorageService.saveData(
        key: LocalStorageKeys.appointments(patientId),
        data: appointments,
      );
    } catch (e) {
      throw CacheException('Failed to cache appointments: $e');
    }
  }

  @override
  Future<List<Map<String, dynamic>>?> getCachedAppointments(
    String patientId,
  ) async {
    try {
      final data = await _localStorageService.getData(
        LocalStorageKeys.appointments(patientId),
      );

      if (data == null) return null;

      return List<Map<String, dynamic>>.from(
        (data as List).map((item) => Map<String, dynamic>.from(item)),
      );
    } catch (e) {
      throw CacheException('Failed to get cached appointments: $e');
    }
  }
}
