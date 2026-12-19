import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/di/injection_container.dart';
import 'package:medical_app/core/enums/response_status.dart';
import 'package:medical_app/core/widgets/custom_app_bar.dart';
import 'package:medical_app/feature/auth/domain/use_cases/session_usecases.dart';
import 'package:medical_app/feature/booking/presentation/cubit/booking_cubit.dart';
import 'package:medical_app/feature/booking/presentation/cubit/my_appointments/my_appointments_cubit.dart';
import 'package:medical_app/feature/chat/presentaion/cubit/create_conversation/create_conversation_cubit.dart';
import 'package:medical_app/feature/doctor_details/presentation/cubit/doctor_details_cubit.dart';
import 'package:medical_app/feature/doctor_details/presentation/widgets/create_conversation_listener.dart';
import 'package:medical_app/feature/doctor_details/presentation/widgets/doctor_details_view_cubit.dart';

class DoctorDetailsView extends StatelessWidget {
  final String doctorId;

  const DoctorDetailsView({super.key, required this.doctorId});

  static const String doctorDetailsRouts = 'doctor_details';

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => di<DoctorDetailsCubit>()..getDoctorDetails(doctorId),
        ),
        BlocProvider(
          create: (_) => di<BookingCubit>()
            ..getBookedTimes(
              doctorId: doctorId,
              appointmentDate: DateTime.now(),
            ),
        ),
        BlocProvider(create: (_) => di<CreateConversationCubit>()),
      ],
      child: Builder(
        builder: (context) {
          return CreateConversationListener(
            child: Scaffold(
              backgroundColor: Colors.white,
              appBar: const CustomAppBar(title: 'Doctor Detail'),
              body: BlocListener<BookingCubit, BookingState>(
                listenWhen: (previous, current) =>
                    previous.status != current.status,
                listener: (context, state) {
                  if (state.status == ResponseStatus.success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Appointment booked successfully'),
                        backgroundColor: Colors.green,
                      ),
                    );

                    context.read<MyAppointmentsCubit>().getMyAppointments();

                    Navigator.pop(context);
                  }

                  if (state.status == ResponseStatus.error) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message ?? 'Something went wrong'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                child: BlocBuilder<BookingCubit, BookingState>(
                  builder: (context, state) {
                    return DoctorDetailsViewCubit(
                      selectedDate: state.selectedDate,
                      selectedTime: state.selectedTime,
                      bookedTimes: state.bookedTimes,

                      onDateSelected: (date) {
                        context.read<BookingCubit>().selectDate(
                          date: date,
                          doctorId: doctorId,
                        );
                      },

                      onTimeSelected: context.read<BookingCubit>().selectTime,

                      onBookAppointment: () {
                        context.read<BookingCubit>().createAppointment(
                          doctorId: doctorId,
                        );
                      },

                      onChatPressed: () {
                        final userResult = di<GetCurrentUserIdUseCase>()();

                        userResult.fold(
                          (failure) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(failure.message),
                                backgroundColor: Colors.red,
                              ),
                            );
                          },
                          (patientId) {
                            if (patientId == null || patientId.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('User not logged in'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }

                            context
                                .read<CreateConversationCubit>()
                                .createConversation(
                                  patientId: patientId,
                                  doctorId: doctorId,
                                );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
