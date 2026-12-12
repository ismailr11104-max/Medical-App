import 'package:medical_app/core/models/doctor_model.dart';

abstract class DoctorDetailsRemoteDataSource {
  Future<DoctorModel> getDoctorDetails(String doctorId);
}
