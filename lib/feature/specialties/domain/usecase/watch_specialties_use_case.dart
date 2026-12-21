import 'package:medical_app/feature/specialties/domain/entities/specialty_entity.dart';
import 'package:medical_app/feature/specialties/domain/repo/specialty_repository.dart';

class WatchSpecialtiesUseCase {
  final SpecialtyRepository _repository;

  WatchSpecialtiesUseCase(this._repository);

  Stream<List<SpecialtyEntity>> call() {
    return _repository.watchSpecialties();
  }
}
