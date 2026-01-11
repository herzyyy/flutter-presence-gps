import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../widgets/custom_app_bar.dart';
import '../models/user.dart';
import '../models/leave_request.dart';

class LeaveRequestPage extends StatefulWidget {
  final Student student;

  const LeaveRequestPage({super.key, required this.student});

  @override
  State<LeaveRequestPage> createState() => _LeaveRequestPageState();
}

class _LeaveRequestPageState extends State<LeaveRequestPage> {
  late List<LeaveRequest> _requests;

  @override
  void initState() {
    super.initState();
    _generateDummyRequests();
  }

  void _generateDummyRequests() {
    _requests = [
      LeaveRequest(
        id: 1,
        employeeId: widget.student.nim,
        employeeName: widget.student.name,
        type: 'Cuti',
        startDate: DateTime(2025, 1, 15),
        endDate: DateTime(2025, 1, 17),
        reason: 'Liburan keluarga',
        requestDate: DateTime(2025, 1, 8),
        status: 'Approved',
        approvalDate: DateTime(2025, 1, 8),
        approverName: 'Manager',
      ),
      LeaveRequest(
        id: 2,
        employeeId: widget.student.nim,
        employeeName: widget.student.name,
        type: 'Ijin',
        startDate: DateTime(2025, 1, 10),
        endDate: DateTime(2025, 1, 10),
        reason: 'Keperluan pribadi',
        requestDate: DateTime(2025, 1, 9),
        status: 'Pending',
      ),
      LeaveRequest(
        id: 3,
        employeeId: widget.student.nim,
        employeeName: widget.student.name,
        type: 'Lembur',
        startDate: DateTime(2025, 1, 12),
        endDate: DateTime(2025, 1, 12),
        reason: 'Closing project',
        requestDate: DateTime(2025, 1, 5),
        status: 'Approved',
        approvalDate: DateTime(2025, 1, 5),
        approverName: 'Team Lead',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Ijin', showBack: true),
      body: RefreshIndicator(
        onRefresh: () async {
          _generateDummyRequests();
          setState(() {});
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Lembur, Ijin & Cuti',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              _infoBanner(),
              const SizedBox(height: 24),
              _addButton(),
              const SizedBox(height: 24),
              _statsRow(),
              const SizedBox(height: 24),
              _requests.isEmpty
                  ? const Center(child: Text('Belum ada pengajuan'))
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _requests.length,
                      itemBuilder: (context, index) {
                        return _requestCard(_requests[index]);
                      },
                    ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= UI COMPONENTS =================

  Widget _infoBanner() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.shade100),
      ),
      child: Row(
        children: const [
          Icon(Icons.info_outline, color: Colors.blue),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Data ijin/cuti bersifat demo. Pengajuan resmi melalui HR Department.',
              style: TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _addButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: _showAddRequestDialog,
        icon: const Icon(Icons.add),
        label: const Text('Ajukan Ijin / Cuti / Lembur'),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  Widget _statsRow() {
    return Row(
      children: [
        Expanded(
          child: _statCard(
            'Lembur',
            _requests.where((r) => r.type == 'Lembur').length,
            Colors.blue,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _statCard(
            'Ijin',
            _requests.where((r) => r.type == 'Ijin').length,
            Colors.orange,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _statCard(
            'Cuti',
            _requests.where((r) => r.type == 'Cuti').length,
            Colors.green,
          ),
        ),
      ],
    );
  }

  Widget _statCard(String label, int count, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 6),
          Text(
            count.toString(),
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _requestCard(LeaveRequest request) {
    return GestureDetector(
      onTap: () => _showRequestDetail(request),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: _getTypeColor(request.type).withOpacity(0.15),
              child: Icon(
                _getTypeIcon(request.type),
                color: _getTypeColor(request.type),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    request.type,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${DateFormat('dd MMM yyyy').format(request.startDate)}'
                    ' - ${DateFormat('dd MMM yyyy').format(request.endDate)}'
                    ' • ${request.getDays()} hari',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            _statusChip(request.status),
          ],
        ),
      ),
    );
  }

  Widget _statusChip(String status) {
    final color = _getStatusColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(status, style: TextStyle(fontSize: 11, color: color)),
    );
  }

  // ================= DETAIL =================

  void _showRequestDetail(LeaveRequest request) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Detail Pengajuan',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 20),
              _detailRow('Tipe', request.type),
              _detailRow(
                'Tanggal',
                '${DateFormat('dd/MM/yyyy').format(request.startDate)}'
                    ' - ${DateFormat('dd/MM/yyyy').format(request.endDate)}',
              ),
              _detailRow('Durasi', '${request.getDays()} hari'),
              _detailRow('Alasan', request.reason),
              _detailRow('Status', request.status),
              if (request.approverName != null)
                _detailRow('Disetujui oleh', request.approverName!),
              const SizedBox(height: 20),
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

  // ================= ADD DIALOG =================

  void _showAddRequestDialog() {
    String selectedType = 'Cuti';
    DateTime startDate = DateTime.now();
    DateTime endDate = DateTime.now();
    final reasonController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    String? reasonError;
    String? dateError;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: const Text('Ajukan Ijin / Cuti / Lembur'),
              content: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DropdownButtonFormField<String>(
                        value: selectedType,
                        decoration: const InputDecoration(
                          labelText: 'Jenis',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                        ),
                        items: const ['Cuti', 'Ijin', 'Lembur']
                            .map(
                              (e) => DropdownMenuItem(value: e, child: Text(e)),
                            )
                            .toList(),
                        onChanged: (value) {
                          setStateDialog(() {
                            selectedType = value!;
                          });
                        },
                      ),
                      const SizedBox(height: 12),
                      _datePicker(
                        label: 'Tanggal Mulai',
                        date: startDate,
                        onPick: (d) {
                          setStateDialog(() {
                            startDate = d;
                            if (endDate.isBefore(startDate)) {
                              endDate = startDate;
                            }
                            dateError = null;
                          });
                        },
                      ),
                      _datePicker(
                        label: 'Tanggal Selesai',
                        date: endDate,
                        onPick: (d) {
                          setStateDialog(() {
                            if (d.isBefore(startDate)) {
                              dateError =
                                  'Tanggal selesai harus >= tanggal mulai';
                            } else {
                              dateError = null;
                            }
                            endDate = d;
                          });
                        },
                      ),
                      if (dateError != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            dateError!,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: reasonController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          labelText: 'Alasan',
                          border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                          errorText: reasonError,
                        ),
                        onChanged: (value) {
                          if (value.trim().isEmpty) {
                            setStateDialog(() {
                              reasonError = 'Alasan tidak boleh kosong';
                            });
                          } else {
                            setStateDialog(() {
                              reasonError = null;
                            });
                          }
                        },
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Alasan tidak boleh kosong';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Batal'),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Validasi tanggal
                    if (endDate.isBefore(startDate)) {
                      setStateDialog(() {
                        dateError = 'Tanggal selesai harus >= tanggal mulai';
                      });
                      return;
                    }

                    // Validasi form
                    if (formKey.currentState!.validate() && dateError == null) {
                      final reason = reasonController.text.trim();
                      _addLeaveRequest(
                        selectedType,
                        startDate,
                        endDate,
                        reason,
                      );
                      Navigator.pop(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Ajukan'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _addLeaveRequest(
    String type,
    DateTime startDate,
    DateTime endDate,
    String reason,
  ) {
    // Generate ID baru (increment dari ID terakhir)
    final newId = _requests.isNotEmpty
        ? (_requests.map((r) => r.id ?? 0).reduce((a, b) => a > b ? a : b) + 1)
        : 1;

    final newRequest = LeaveRequest(
      id: newId,
      employeeId: widget.student.nim,
      employeeName: widget.student.name,
      type: type,
      startDate: startDate,
      endDate: endDate,
      reason: reason,
      requestDate: DateTime.now(),
      status: 'Pending',
    );

    setState(() {
      _requests.insert(0, newRequest);
    });

    final days = newRequest.getDays();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Pengajuan $type untuk $days hari berhasil ditambahkan'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Widget _datePicker({
    required String label,
    required DateTime date,
    required Function(DateTime) onPick,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label),
      subtitle: Text(DateFormat('dd/MM/yyyy').format(date)),
      trailing: const Icon(Icons.calendar_today),
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: date,
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(const Duration(days: 365)),
        );
        if (picked != null) {
          onPick(picked);
        }
      },
    );
  }

  // ================= HELPERS =================

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          SizedBox(
            width: 110,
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

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Approved':
        return Colors.green;
      case 'Pending':
        return Colors.orange;
      case 'Rejected':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case 'Lembur':
        return Colors.blue;
      case 'Ijin':
        return Colors.orange;
      case 'Cuti':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  IconData _getTypeIcon(String type) {
    switch (type) {
      case 'Lembur':
        return Icons.timer;
      case 'Ijin':
        return Icons.event_busy;
      case 'Cuti':
        return Icons.beach_access;
      default:
        return Icons.help_outline;
    }
  }
}
