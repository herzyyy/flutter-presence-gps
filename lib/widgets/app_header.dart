import 'package:flutter/material.dart';

class AppHeader extends StatelessWidget {
  final double radiusMeter;
  final VoidCallback onHistory;
  final VoidCallback onLogout;

  const AppHeader({
    super.key,
    required this.radiusMeter,
    required this.onHistory,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1D4ED8), Color(0xFF2563EB)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.fingerprint, color: Colors.white, size: 30),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Presensi Digital",
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  "Validasi lokasi real-time",
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          Row(
            children: [
              Chip(
                backgroundColor: Colors.white,
                label: Text(
                  "${radiusMeter.toInt()} m",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                avatar: const Icon(Icons.radar, size: 18),
              ),
              const SizedBox(width: 8),
              _HeaderMenu(onHistory: onHistory, onLogout: onLogout),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeaderMenu extends StatelessWidget {
  final VoidCallback onHistory;
  final VoidCallback onLogout;

  const _HeaderMenu({required this.onHistory, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.menu, color: Colors.white),
      onSelected: (value) {
        if (value == 'history') onHistory();
        if (value == 'logout') onLogout();
      },
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: 'history',
          child: ListTile(
            dense: true,
            leading: Icon(Icons.history),
            title: Text("Riwayat Presensi"),
          ),
        ),
        const PopupMenuItem(
          value: 'logout',
          child: ListTile(
            dense: true,
            leading: Icon(Icons.logout),
            title: Text("Logout"),
          ),
        ),
      ],
    );
  }
}

