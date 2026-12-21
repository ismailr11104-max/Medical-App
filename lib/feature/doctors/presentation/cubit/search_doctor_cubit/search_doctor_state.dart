part of 'search_doctor_cubit.dart';

abstract class SearchDoctorState {
  const SearchDoctorState();
}

class SearchDoctorInitial extends SearchDoctorState {
  const SearchDoctorInitial();
}

class SearchDoctorLoading extends SearchDoctorState {
  const SearchDoctorLoading();
}

class SearchDoctorSuccess extends SearchDoctorState {
  final List<DoctorEntity> doctors;

  const SearchDoctorSuccess(this.doctors);
}

class SearchDoctorError extends SearchDoctorState {
  final String message;

  const SearchDoctorError(this.message);
}
