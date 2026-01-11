import 'package:flutter/material.dart';
import '../models/user.dart';
import 'ticket_list_page.dart';
import 'ticket_report_page.dart';
import 'kasbon_page.dart';
import 'leave_request_page.dart';
import 'shift_page.dart';
import 'company_info_page.dart';
import '../utils/responsive.dart';

class HomePage extends StatefulWidget {
  final Student student;

  const HomePage({super.key, required this.student});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final List<Map<String, dynamic>> _menuItems;

  @override
  void initState() {
    super.initState();
    _menuItems = [
      {
        'title': 'Report',
        'icon': Icons.trending_up_rounded,
        'color': const Color(0xFF10B981),
        'page': TicketReportPage(student: widget.student),
      },
      {
        'title': 'Tiket',
        'icon': Icons.confirmation_number_outlined,
        'color': const Color(0xFFF59E0B),
        'page': TicketListPage(student: widget.student),
      },
      {
        'title': 'Kasbon',
        'icon': Icons.account_balance_wallet_outlined,
        'color': const Color(0xFFEF4444),
        'page': KasbonPage(student: widget.student),
      },
      {
        'title': 'Izin',
        'icon': Icons.event_available_outlined,
        'color': const Color(0xFF8B5CF6),
        'page': LeaveRequestPage(student: widget.student),
      },
      {
        'title': 'Shift',
        'icon': Icons.schedule_outlined,
        'color': const Color(0xFF06B6D4),
        'page': ShiftPage(student: widget.student),
      },
      {
        'title': 'Perusahaan',
        'icon': Icons.business_outlined,
        'color': const Color(0xFF6366F1),
        'page': CompanyInfoPage(student: widget.student),
      },
    ];
  }

  void _navigateTo(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(theme),
          const SizedBox(height: 28),
          Text(
            'Menu Utama',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: Responsive.isMobile(context) ? 3 : 4,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.9,
            ),
            itemCount: _menuItems.length,
            itemBuilder: (context, index) {
              final item = _menuItems[index];
              return _MenuCard(
                title: item['title'],
                icon: item['icon'],
                color: item['color'],
                onTap: () => _navigateTo(item['page']),
              );
            },
          ),
        ],
      ),
    );
  }

  /// =======================
  /// HEADER / PROFILE CARD
  /// =======================
  Widget _buildHeader(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24), // lebih tinggi
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 34,
            backgroundColor: Colors.white.withOpacity(0.2),
            child: const Icon(
              Icons.person_outline,
              color: Colors.white,
              size: 30,
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Selamat Datang',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  widget.student.name,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 6),

                /// POSISI
                Text(
                  'Software Engineer', // ganti ke student.position jika ada
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withOpacity(0.95),
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 2),

                /// DEPARTEMEN
                Text(
                  'IT Department', // ganti ke student.department jika ada
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 8),

                /// ID / NIM
                Text(
                  'ID: ${widget.student.nim}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white60,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// =======================
/// MENU CARD COMPONENT
/// =======================
class _MenuCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _MenuCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.14),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 26),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
