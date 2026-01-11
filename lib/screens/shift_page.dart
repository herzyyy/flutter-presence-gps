import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../widgets/custom_app_bar.dart';
import '../models/user.dart';
import '../models/shift.dart';

class ShiftPage extends StatefulWidget {
  final Student student;

  const ShiftPage({super.key, required this.student});

  @override
  State<ShiftPage> createState() => _ShiftPageState();
}

class _ShiftPageState extends State<ShiftPage> {
  DateTime _selectedMonth = DateTime.now();
  late List<Shift> _shifts;

  @override
  void initState() {
    super.initState();
    _generateDummyShifts();
  }

  void _generateDummyShifts() {
    final now = DateTime.now();
    _shifts = [
      Shift(
        id: 1,
        employeeId: widget.student.nim,
        employeeName: widget.student.name,
        date: now.subtract(const Duration(days: 3)),
        shiftType: 'Pagi',
        startTime: '08:00',
        endTime: '17:00',
        status: 'Completed',
      ),
      Shift(
        id: 2,
        employeeId: widget.student.nim,
        employeeName: widget.student.name,
        date: now.subtract(const Duration(days: 2)),
        shiftType: 'Sore',
        startTime: '14:00',
        endTime: '23:00',
        status: 'Completed',
      ),
      Shift(
        id: 3,
        employeeId: widget.student.nim,
        employeeName: widget.student.name,
        date: now.subtract(const Duration(days: 1)),
        shiftType: 'Malam',
        startTime: '23:00',
        endTime: '08:00',
        status: 'Completed',
      ),
      Shift(
        id: 4,
        employeeId: widget.student.nim,
        employeeName: widget.student.name,
        date: now,
        shiftType: 'Pagi',
        startTime: '08:00',
        endTime: '17:00',
        status: 'Scheduled',
      ),
      Shift(
        id: 5,
        employeeId: widget.student.nim,
        employeeName: widget.student.name,
        date: now.add(const Duration(days: 1)),
        shiftType: 'Sore',
        startTime: '14:00',
        endTime: '23:00',
        status: 'Scheduled',
      ),
    ];
  }

  List<Shift> _getShiftsForDisplay() {
    return _shifts..sort((a, b) => a.date.compareTo(b.date));
  }

  @override
  Widget build(BuildContext context) {
    final shifts = _getShiftsForDisplay();

    return Scaffold(
      appBar: const CustomAppBar(title: 'Shift Kerja', showBack: true),
      body: RefreshIndicator(
        onRefresh: () async {
          _generateDummyShifts();
          setState(() {});
        },
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _header(context),
            const SizedBox(height: 20),
            _infoCard(),
            const SizedBox(height: 24),
            _monthSelector(context),
            const SizedBox(height: 24),
            if (shifts.isEmpty)
              _emptyState()
            else
              ...shifts.map(_buildShiftCard),
          ],
        ),
      ),
    );
  }

  // ================= UI SECTIONS =================

  Widget _header(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Jadwal Kerja',
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 6),
        Text(
          'Shifting & jam kerja karyawan',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _infoCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.indigo.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: Colors.indigo[400]),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Data jadwal bersifat demo. Jadwal resmi tersedia di sistem HR.',
              style: TextStyle(fontSize: 12, color: Colors.indigo[700]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _monthSelector(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () {
            setState(() {
              _selectedMonth = DateTime(
                _selectedMonth.year,
                _selectedMonth.month - 1,
              );
            });
          },
          icon: const Icon(Icons.chevron_left),
        ),
        Text(
          DateFormat('MMMM yyyy', 'id_ID').format(_selectedMonth),
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        IconButton(
          onPressed: () {
            setState(() {
              _selectedMonth = DateTime(
                _selectedMonth.year,
                _selectedMonth.month + 1,
              );
            });
          },
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }

  Widget _emptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Column(
          children: [
            Icon(Icons.event_busy, size: 48, color: Colors.grey[400]),
            const SizedBox(height: 12),
            Text('Belum ada jadwal', style: TextStyle(color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }

  Widget _buildShiftCard(Shift shift) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => _showShiftDetail(shift),
        child: Row(
          children: [
            _dateBadge(shift),
            const SizedBox(width: 14),
            Expanded(child: _shiftInfo(shift)),
            _statusChip(shift.status),
          ],
        ),
      ),
    );
  }

  Widget _dateBadge(Shift shift) {
    final color = _getShiftTypeColor(shift.shiftType);

    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Center(
        child: Text(
          DateFormat('dd').format(shift.date),
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ),
    );
  }

  Widget _shiftInfo(Shift shift) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          shift.shiftType,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        Text(
          DateFormat('dd MMM yyyy', 'id_ID').format(shift.date),
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
        const SizedBox(height: 2),
        Text(
          '${shift.startTime} – ${shift.endTime}',
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }

  Widget _statusChip(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _getStatusColor(status),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: const TextStyle(color: Colors.white, fontSize: 11),
      ),
    );
  }

  // ================= DETAIL & HELPERS =================

  void _showShiftDetail(Shift shift) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Detail Jadwal',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 20),
              _detailRow(
                'Tanggal',
                DateFormat('dd/MM/yyyy').format(shift.date),
              ),
              _detailRow(
                'Hari',
                DateFormat('EEEE', 'id_ID').format(shift.date),
              ),
              _detailRow('Shift', shift.shiftType),
              _detailRow('Jam', '${shift.startTime} - ${shift.endTime}'),
              _detailRow('Status', shift.status),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Tutup'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  Color _getShiftTypeColor(String type) {
    switch (type) {
      case 'Pagi':
        return Colors.orange;
      case 'Sore':
        return Colors.blue;
      case 'Malam':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Scheduled':
        return Colors.blue;
      case 'Completed':
        return Colors.green;
      case 'Absent':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
