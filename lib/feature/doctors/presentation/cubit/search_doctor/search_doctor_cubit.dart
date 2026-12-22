import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/entities/doctor_entity.dart';
import 'package:medical_app/feature/doctors/domain/usecase/search_doctors_usecase.dart';

part 'search_doctor_state.dart';

class SearchDoctorCubit extends Cubit<SearchDoctorState> {
  final SearchDoctorsUseCase _searchDoctorsUseCase;

  Timer? _debounce;
  int _requestId = 0;

  SearchDoctorCubit(this._searchDoctorsUseCase)
    : super(const SearchDoctorInitial());

  void searchDoctors(String query) {
    _debounce?.cancel();

    final requestId = ++_requestId;
    final searchQuery = query.trim();

    if (searchQuery.length < 2) {
      emit(const SearchDoctorInitial());
      return;
    }

    emit(const SearchDoctorLoading());

    _debounce = Timer(const Duration(milliseconds: 400), () async {
      final result = await _searchDoctorsUseCase(searchQuery);

      if (isClosed || requestId != _requestId) return;

      result.fold(
        (failure) => emit(SearchDoctorError(failure.message)),
        (doctors) => emit(SearchDoctorSuccess(doctors)),
      );
    });
  }

  void clearSearch() {
    _debounce?.cancel();
    _requestId++;
    emit(const SearchDoctorInitial());
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
