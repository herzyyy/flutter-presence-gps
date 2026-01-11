import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget {
  final VoidCallback onUpdateLocation;
  final VoidCallback? onAttend;
  final bool isAttendEnabled;

  const ActionButtons({
    super.key,
    required this.onUpdateLocation,
    required this.onAttend,
    required this.isAttendEnabled,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: onUpdateLocation,
            icon: const Icon(Icons.gps_fixed),
            label: const Text("Update Lokasi"),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: FilledButton.icon(
            onPressed: isAttendEnabled ? onAttend : null,
            icon: const Icon(Icons.verified),
            label: const Text("Presensi"),
          ),
        ),
      ],
    );
  }
}

