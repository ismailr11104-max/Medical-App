import 'package:flutter/material.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/date_formatter.dart';
import 'package:medical_app/feature/booking/domain/entities/appointment_entity.dart';

class AppointmentInfo extends StatelessWidget {
  final AppointmentEntity appointment;

  const AppointmentInfo({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    final doctor = appointment.doctor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doctor?.fullName ?? 'Doctor',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    doctor?.jobTitle ?? 'Medical Specialist',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            _buildDoctorImage(doctor?.avatarUrl),
          ],
        ),

        const SizedBox(height: 18),

        Wrap(
          spacing: 12,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _buildDetail(
              icon: Icons.calendar_month_outlined,
              value: DateFormatter.toDateOnly(appointment.appointmentDate),
            ),
            _buildDetail(
              icon: Icons.access_time,
              value: appointment.appointmentTime,
            ),
            _buildStatus(appointment.status),
          ],
        ),
      ],
    );
  }

  Widget _buildDetail({required IconData icon, required String value}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: const Color(0xFF555555)),
        const SizedBox(width: 5),
        Text(
          value,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: Color(0xFF555555),
          ),
        ),
      ],
    );
  }

  Widget _buildDoctorImage(String? imageUrl) {
    return ClipOval(
      child: imageUrl != null && imageUrl.isNotEmpty
          ? Image.network(
              imageUrl,
              width: 42,
              height: 42,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return _imagePlaceholder();
              },
            )
          : _imagePlaceholder(),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      width: 42,
      height: 42,
      color: const Color(0xFFE8F3F1),
      alignment: Alignment.center,
      child: const Icon(
        Icons.person_outline,
        size: 25,
        color: AppColors.primary,
      ),
    );
  }

  Widget _buildStatus(String status) {
    late final Color statusColor;
    late final String statusText;

    switch (status) {
      case 'pending':
        statusColor = Colors.orange;
        statusText = 'Pending';
        break;
      case 'confirmed':
        statusColor = const Color(0xFF70D978);
        statusText = 'Confirmed';
        break;
      case 'completed':
        statusColor = Colors.blue;
        statusText = 'Completed';
        break;
      case 'canceled':
        statusColor = Colors.red;
        statusText = 'Canceled';
        break;
      default:
        statusColor = Colors.grey;
        statusText = status;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: statusColor, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          statusText,
          style: const TextStyle(fontSize: 10, color: Color(0xFF555555)),
        ),
      ],
    );
  }
}
