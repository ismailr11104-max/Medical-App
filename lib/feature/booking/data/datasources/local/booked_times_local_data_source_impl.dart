import 'package:medical_app/core/error/exceptions.dart';
import 'package:medical_app/core/services/local_storage_service/local_storage_keys.dart';
import 'package:medical_app/core/services/local_storage_service/local_storage_service.dart';
import 'package:medical_app/core/utils/date_formatter.dart';
import 'package:medical_app/feature/booking/data/datasources/local/booked_times_local_data_source.dart';

class BookedTimesLocalDataSourceImpl implements BookedTimesLocalDataSource {
  final LocalStorageService _localStorageService;

  BookedTimesLocalDataSourceImpl(this._localStorageService);

  @override
  Future<void> cacheBookedTimes({
    required String doctorId,
    required DateTime appointmentDate,
    required List<String> bookedTimes,
  }) async {
    try {
      final dateKey = DateFormatter.toDateOnly(appointmentDate);

      await _localStorageService.saveData(
        key: LocalStorageKeys.bookedTimes(doctorId, dateKey),
        data: bookedTimes,
      );
    } catch (e) {
      throw CacheException('Failed to cache booked times: $e');
    }
  }

  @override
  Future<List<String>?> getCachedBookedTimes({
    required String doctorId,
    required DateTime appointmentDate,
  }) async {
    try {
      final dateKey = DateFormatter.toDateOnly(appointmentDate);

      final data = await _localStorageService.getData(
        LocalStorageKeys.bookedTimes(doctorId, dateKey),
      );

      if (data == null) return null;

      return List<String>.from(data);
    } catch (e) {
      throw CacheException('Failed to get cached booked times: $e');
    }
  }
}
