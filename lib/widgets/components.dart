import 'package:flutter/material.dart';

class InfoRow extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const InfoRow({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(value, style: const TextStyle(fontSize: 13)),
            ],
          ),
        )
      ],
    );
  }
}

class StatusChip extends StatelessWidget {
  final bool isInRadius;
  final String status;

  const StatusChip({
    super.key,
    required this.isInRadius,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final bool success = status.toLowerCase().contains("berhasil");
    final Color color = success ? Colors.green : (isInRadius ? Colors.orange : Colors.red);

    return Chip(
      backgroundColor: color.withOpacity(0.12),
      side: BorderSide(color: color),
      label: Text(
        success ? "Berhasil" : isInRadius ? "Siap" : "Di luar",
        style: TextStyle(color: color),
      ),
      avatar: Icon(success ? Icons.check_circle : Icons.info, size: 18, color: color),
    );
  }
}

