import 'package:equatable/equatable.dart';
import 'package:medical_app/feature/specialties/domain/entities/specialty_entity.dart';

sealed class SpecialtyState extends Equatable {
  const SpecialtyState();

  @override
  List<Object?> get props => [];
}

class SpecialtyInitial extends SpecialtyState {
  const SpecialtyInitial();
}

class SpecialtyLoading extends SpecialtyState {
  const SpecialtyLoading();
}

class SpecialtySuccess extends SpecialtyState {
  final List<SpecialtyEntity> specialties;

  const SpecialtySuccess(this.specialties);

  @override
  List<Object?> get props => [specialties];
}

class SpecialtyError extends SpecialtyState {
  final String message;

  const SpecialtyError(this.message);

  @override
  List<Object?> get props => [message];
}
