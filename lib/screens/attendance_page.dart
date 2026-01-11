import 'dart:async';
import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_map/flutter_map.dart';

import '../models/user.dart';
import '../models/attendance.dart';
import '../services/location_service.dart';
import '../services/api_service.dart';
import '../database/database_helper.dart';
import '../widgets/modern_card.dart';
import '../widgets/primary_button.dart';
import '../utils/responsive.dart';

class AttendancePage extends StatefulWidget {
  final Student student;

  const AttendancePage({super.key, required this.student});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  static const LatLng campusCoordinate = LatLng(-6.6957243, 106.8553142);
  static const double allowedRadius = 100;

  String latitude = '-';
  String longitude = '-';
  double? distanceToCampus;
  bool isInRadius = false;
  bool isMocked = false;

  bool hasAttended = false;
  bool hasCheckedOut = false;
  bool isLoading = false;

  String attendanceStatus = 'Belum presensi';
  Attendance? todayAttendance;

  LatLng? currentPosition;
  final MapController _mapController = MapController();
  final DatabaseHelper _dbHelper = DatabaseHelper();

  DateTime? _checkInTime;
  int _remainingSeconds = 0;
  Timer? _countdownTimer;

  @override
  void initState() {
    super.initState();
    _loadTodayAttendance();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  Future<void> _loadTodayAttendance() async {
    final attendance = await _dbHelper.getTodayAttendance(widget.student.nim);

    if (attendance != null) {
      hasAttended = true;
      hasCheckedOut = attendance.checkOutTime != null;

      if (!hasCheckedOut) {
        _checkInTime = attendance.checkInTime;
        _startCountdown();
      }

      attendanceStatus = hasCheckedOut
          ? 'Masuk ${_formatTime(attendance.checkInTime)} | '
                'Keluar ${_formatTime(attendance.checkOutTime!)}'
          : 'Sudah presensi masuk ${_formatTime(attendance.checkInTime)}';
    }

    setState(() {
      todayAttendance = attendance;
    });
  }

  void _startCountdown() {
    if (_checkInTime == null) return;

    _countdownTimer?.cancel();
    final now = DateTime.now();
    final elapsed = now.difference(_checkInTime!).inSeconds;
    final remaining = 5 - elapsed;

    if (remaining > 0) {
      _remainingSeconds = remaining;
      _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
        setState(() {
          _remainingSeconds--;
          if (_remainingSeconds <= 0) {
            timer.cancel();
            _remainingSeconds = 0;
          }
        });
      });
    } else {
      _remainingSeconds = 0;
    }
  }

  bool get _canCheckout {
    if (!hasAttended || hasCheckedOut) return false;
    return _remainingSeconds <= 0;
  }

  void _updateDistance(LatLng position) {
    final distance = LocationService.distanceInMeters(
      position,
      campusCoordinate,
    );

    distanceToCampus = distance;
    isInRadius = distance <= allowedRadius;
  }

  Future<void> _getLocation() async {
    final position = await LocationService.getCurrentPosition();
    if (position == null) return;

    setState(() {
      latitude = position.latitude.toString();
      longitude = position.longitude.toString();
      currentPosition = LatLng(position.latitude, position.longitude);
      isMocked = position.isMocked;

      if (isMocked) {
        isInRadius = false;
        attendanceStatus = 'Lokasi terdeteksi palsu (Fake GPS)';
        return;
      }

      _updateDistance(currentPosition!);
      attendanceStatus = 'Lokasi terdeteksi, silakan presensi';
    });

    _mapController.move(currentPosition!, 16);
  }

  Future<void> _handleAttendance() async {
    if (!isInRadius || currentPosition == null) {
      _showMessage(
        'Gagal presensi, di luar radius ${allowedRadius.toInt()} m',
        Colors.red,
      );
      return;
    }

    if (hasAttended && !hasCheckedOut) {
      await _handleCheckout();
      return;
    }

    if (hasAttended && hasCheckedOut) {
      _showMessage(
        'Anda sudah presensi masuk dan keluar hari ini',
        Colors.orange,
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      final attendance = Attendance(
        employeeId: widget.student.nim,
        employeeName: widget.student.name,
        date: DateTime.now(),
        checkInTime: DateTime.now(),
        checkInLatitude: currentPosition!.latitude,
        checkInLongitude: currentPosition!.longitude,
        status: 'Proses',
        isGeofenced: true,
      );

      final id = await _dbHelper.insertAttendance(attendance);
      await ApiService.submitAttendance(attendance);

      setState(() {
        hasAttended = true;
        _checkInTime = attendance.checkInTime;
        todayAttendance = attendance.copyWith(id: id);
        attendanceStatus = 'Presensi masuk berhasil';
        isLoading = false;
      });

      _startCountdown();
      _showMessage('Presensi berhasil disimpan', Colors.green);
    } catch (e) {
      setState(() => isLoading = false);
      _showMessage('Gagal presensi: $e', Colors.red);
    }
  }

  Future<void> _handleCheckout() async {
    if (!isInRadius || todayAttendance == null || currentPosition == null)
      return;

    setState(() => isLoading = true);

    try {
      final updatedAttendance = todayAttendance!.copyWith(
        checkOutTime: DateTime.now(),
        checkOutLatitude: currentPosition!.latitude,
        checkOutLongitude: currentPosition!.longitude,
        status: 'Present',
      );

      await _dbHelper.updateAttendance(updatedAttendance);
      await ApiService.submitCheckout(updatedAttendance);

      setState(() {
        hasCheckedOut = true;
        todayAttendance = updatedAttendance;
        attendanceStatus =
            'Masuk ${_formatTime(updatedAttendance.checkInTime)} | '
            'Keluar ${_formatTime(updatedAttendance.checkOutTime!)}';
        isLoading = false;
      });

      _countdownTimer?.cancel();
      _remainingSeconds = 0;
      _checkInTime = null;
      _showMessage('Presensi keluar berhasil', Colors.green);
    } catch (e) {
      setState(() => isLoading = false);
      _showMessage('Gagal presensi keluar: $e', Colors.red);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildMapSection(context),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Informasi Lokasi',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ModernCard(child: _buildLocationInfo()),
                  const SizedBox(height: 24),
                  _buildStatusCard(theme),
                  const SizedBox(height: 24),
                  _buildActionButtons(),
                  if (todayAttendance != null) ...[
                    const SizedBox(height: 32),
                    Text(
                      'Presensi Hari Ini',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ModernCard(child: _buildAttendanceDetail(todayAttendance!)),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= MAP =================
  Widget _buildMapSection(BuildContext context) {
    return Container(
      height: Responsive.isMobile(context) ? 260 : 380,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: FlutterMap(
        mapController: _mapController,
        options: MapOptions(
          initialCenter: campusCoordinate,
          initialZoom: 16,
          interactionOptions: const InteractionOptions(
            flags: InteractiveFlag.all,
          ),
        ),
        children: [
          /// TILE AMAN UNTUK APK (PRODUCTION)
          TileLayer(
            urlTemplate:
                'https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}{r}.png',
            subdomains: const ['a', 'b', 'c'],
            retinaMode: true,
          ),

          /// GEOFENCE
          CircleLayer(
            circles: [
              CircleMarker(
                point: campusCoordinate,
                radius: allowedRadius,
                color: Colors.blue.withOpacity(0.15),
                borderColor: Colors.blue,
                borderStrokeWidth: 2,
              ),
            ],
          ),

          /// MARKER
          MarkerLayer(
            markers: [
              if (currentPosition != null)
                Marker(
                  point: currentPosition!,
                  width: 40,
                  height: 40,
                  child: const Icon(
                    Icons.location_on_rounded,
                    color: Colors.red,
                    size: 36,
                  ),
                ),
              Marker(
                point: campusCoordinate,
                width: 40,
                height: 40,
                child: const Icon(
                  Icons.apartment_rounded,
                  color: Colors.blue,
                  size: 36,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// ================= UI =================
  Widget _buildLocationInfo() {
    return Column(
      children: [
        _infoRow('Latitude', latitude),
        const SizedBox(height: 8),
        _infoRow('Longitude', longitude),
        if (distanceToCampus != null) ...[
          const SizedBox(height: 8),
          _infoRow(
            'Jarak dari Kantor',
            '${distanceToCampus!.toStringAsFixed(1)} m',
          ),
        ],
      ],
    );
  }

  Widget _buildStatusCard(ThemeData theme) {
    final color = _getStatusColor();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Status Presensi',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
          const SizedBox(height: 8),
          Text(attendanceStatus),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    final isCheckoutButton = hasAttended && !hasCheckedOut;
    final buttonLabel = isCheckoutButton
        ? (_remainingSeconds > 0
              ? 'Tunggu ${_remainingSeconds}s'
              : 'Presensi Keluar')
        : 'Presensi Masuk';

    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _getLocation,
            icon: const Icon(Icons.my_location_outlined),
            label: const Text('Deteksi Lokasi'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: PrimaryButton(
            label: buttonLabel,
            isLoading: isLoading,
            onPressed:
                isLoading ||
                    (hasAttended && hasCheckedOut) ||
                    (isCheckoutButton && !_canCheckout)
                ? null
                : _handleAttendance,
          ),
        ),
      ],
    );
  }

  Widget _buildAttendanceDetail(Attendance attendance) {
    return Column(
      children: [
        _detailRow('Waktu Masuk', _formatTime(attendance.checkInTime)),
        if (attendance.checkOutTime != null) ...[
          const SizedBox(height: 12),
          _detailRow('Waktu Keluar', _formatTime(attendance.checkOutTime!)),
        ],
        const SizedBox(height: 12),
        _detailRow('Status', attendance.status),
        const SizedBox(height: 12),
        _detailRow(
          'Geofence',
          attendance.isGeofenced ? 'Dalam Area' : 'Luar Area',
        ),
      ],
    );
  }

  /// ================= HELPERS =================
  Widget _infoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: Colors.grey[600])),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _detailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: Colors.grey[600])),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }

  void _showMessage(String message, Color color) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message), backgroundColor: color));
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}';
  }

  Color _getStatusColor() {
    if (hasAttended && hasCheckedOut) return Colors.green;
    if (hasAttended) return Colors.blue;
    return Colors.red;
  }
}

/// ================= EXTENSION =================
extension AttendanceCopy on Attendance {
  Attendance copyWith({
    int? id,
    DateTime? checkOutTime,
    double? checkOutLatitude,
    double? checkOutLongitude,
    String? status,
  }) {
    return Attendance(
      id: id ?? this.id,
      employeeId: employeeId,
      employeeName: employeeName,
      date: date,
      checkInTime: checkInTime,
      checkOutTime: checkOutTime ?? this.checkOutTime,
      checkInLatitude: checkInLatitude,
      checkInLongitude: checkInLongitude,
      checkOutLatitude: checkOutLatitude ?? this.checkOutLatitude,
      checkOutLongitude: checkOutLongitude ?? this.checkOutLongitude,
      status: status ?? this.status,
      isGeofenced: isGeofenced,
    );
  }
}
