import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

import '../models/user.dart';
import 'components.dart';

class StatusCard extends StatelessWidget {
  final Student student;
  final LatLng campusCoordinate;
  final String latitude;
  final String longitude;
  final double? distanceToCampus;
  final bool isMocked;
  final bool isInRadius;
  final String attendanceStatus;

  const StatusCard({
    super.key,
    required this.student,
    required this.campusCoordinate,
    required this.latitude,
    required this.longitude,
    required this.distanceToCampus,
    required this.isMocked,
    required this.isInRadius,
    required this.attendanceStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Status Presensi",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                StatusChip(isInRadius: isInRadius, status: attendanceStatus),
              ],
            ),
            const SizedBox(height: 14),
            InfoRow(
              title: "Mahasiswa",
              value: "${student.name} • ${student.nim}",
              icon: Icons.person,
            ),
            const SizedBox(height: 10),
            InfoRow(
              title: "Lokasi Kampus",
              value:
                  "${campusCoordinate.latitude}, ${campusCoordinate.longitude}",
              icon: Icons.school,
            ),
            const SizedBox(height: 10),
            InfoRow(
              title: "Lokasi Anda",
              value: "$latitude , $longitude",
              icon: Icons.my_location,
            ),
            const SizedBox(height: 10),
            if (!isMocked && distanceToCampus != null)
              InfoRow(
                title: "Jarak ke Kampus",
                value: "${distanceToCampus!.toStringAsFixed(1)} m",
                icon: Icons.route,
              ),
            if (isMocked)
              const InfoRow(
                title: "Keamanan",
                value: "Terdeteksi Fake GPS",
                icon: Icons.warning,
              ),
            const SizedBox(height: 12),
            Text(
              attendanceStatus,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: isInRadius ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
