part of 'search_doctor_cubit.dart';

sealed class SearchDoctorState extends Equatable {
  const SearchDoctorState();
}

class SearchDoctorInitial extends SearchDoctorState {
  const SearchDoctorInitial();

  @override
  List<Object?> get props => [];
}

class SearchDoctorLoading extends SearchDoctorState {
  const SearchDoctorLoading();
  @override
  List<Object?> get props => [];
}

class SearchDoctorSuccess extends SearchDoctorState {
  final List<DoctorEntity> doctors;

  const SearchDoctorSuccess(this.doctors);
  @override
  List<Object?> get props => [doctors];
}

class SearchDoctorError extends SearchDoctorState {
  final String message;

  const SearchDoctorError(this.message);
  @override
  List<Object?> get props => [message];
}
