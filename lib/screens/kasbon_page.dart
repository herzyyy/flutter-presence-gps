import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../widgets/custom_app_bar.dart';
import '../models/user.dart';
import '../models/kasbon.dart';

class KasbonPage extends StatefulWidget {
  final Student student;

  const KasbonPage({super.key, required this.student});

  @override
  State<KasbonPage> createState() => _KasbonPageState();
}

class _KasbonPageState extends State<KasbonPage> {
  late List<Kasbon> _kasbonList;

  @override
  void initState() {
    super.initState();
    _generateDummyKasbon();
  }

  void _generateDummyKasbon() {
    _kasbonList = [
      Kasbon(
        id: 1,
        employeeId: widget.student.nim,
        employeeName: widget.student.name,
        amount: 5000000,
        reason: 'Biaya pengobatan keluarga',
        requestDate: DateTime(2025, 1, 8),
        status: 'Approved',
        approvalDate: DateTime(2025, 1, 8),
        approverName: 'Manager',
      ),
      Kasbon(
        id: 2,
        employeeId: widget.student.nim,
        employeeName: widget.student.name,
        amount: 3000000,
        reason: 'Kebutuhan mendadak',
        requestDate: DateTime(2025, 1, 9),
        status: 'Pending',
      ),
      Kasbon(
        id: 3,
        employeeId: widget.student.nim,
        employeeName: widget.student.name,
        amount: 2000000,
        reason: 'Cicilan hutang',
        requestDate: DateTime(2025, 1, 5),
        status: 'Approved',
        approvalDate: DateTime(2025, 1, 6),
        approverName: 'Finance Manager',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final totalAmount = _kasbonList.fold<double>(0, (sum, k) => sum + k.amount);
    final approvedAmount = _kasbonList
        .where((k) => k.status == 'Approved')
        .fold<double>(0, (sum, k) => sum + k.amount);

    return Scaffold(
      appBar: CustomAppBar(title: 'Kasbon', showBack: true),
      body: RefreshIndicator(
        onRefresh: () async {
          _generateDummyKasbon();
          setState(() {});
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(),
              const SizedBox(height: 16),
              _infoBanner(),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: _summaryCard(
                      'Total Pengajuan',
                      totalAmount,
                      Colors.deepPurple,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _summaryCard(
                      'Disetujui',
                      approvedAmount,
                      Colors.green,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _addButton(),
              const SizedBox(height: 24),
              _kasbonList.isEmpty
                  ? const Center(child: Text('Belum ada pengajuan kasbon'))
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _kasbonList.length,
                      itemBuilder: (context, index) {
                        return _kasbonCard(_kasbonList[index]);
                      },
                    ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= UI COMPONENTS =================

  Widget _header() {
    return Text(
      'Pengajuan Kasbon',
      style: Theme.of(context).textTheme.titleLarge,
    );
  }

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
              'Data kasbon bersifat demo. Pengajuan resmi melalui Finance Department.',
              style: TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryCard(String title, double amount, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 8),
          Text(
            'Rp ${_formatCurrency(amount.toInt())}',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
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
        onPressed: _showAddKasbonDialog,
        icon: const Icon(Icons.add),
        label: const Text('Ajukan Kasbon'),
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

  Widget _kasbonCard(Kasbon kasbon) {
    return GestureDetector(
      onTap: () => _showKasbonDetail(kasbon),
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
              backgroundColor: _getStatusColor(kasbon.status).withOpacity(0.15),
              child: Icon(
                Icons.payments,
                color: _getStatusColor(kasbon.status),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    kasbon.reason,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormat('dd MMM yyyy').format(kasbon.requestDate),
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Rp ${_formatCurrency(kasbon.amount.toInt())}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                _statusChip(kasbon.status),
              ],
            ),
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

  // ================= DETAIL & DIALOG =================

  void _showKasbonDetail(Kasbon kasbon) {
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
                'Detail Kasbon',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 20),
              _detailRow('Alasan', kasbon.reason),
              _detailRow(
                'Jumlah',
                'Rp ${_formatCurrency(kasbon.amount.toInt())}',
              ),
              _detailRow('Status', kasbon.status),
              _detailRow(
                'Tanggal',
                DateFormat('dd/MM/yyyy').format(kasbon.requestDate),
              ),
              if (kasbon.approverName != null)
                _detailRow('Disetujui oleh', kasbon.approverName!),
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

  void _showAddKasbonDialog() {
    final reasonController = TextEditingController();
    final amountController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    String? reasonError;
    String? amountError;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: const Text('Ajukan Kasbon'),
              content: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: reasonController,
                      decoration: InputDecoration(
                        labelText: 'Alasan',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        errorText: reasonError,
                      ),
                      maxLines: 3,
                      onChanged: (value) {
                        if (value.trim().isEmpty) {
                          setDialogState(() {
                            reasonError = 'Alasan tidak boleh kosong';
                          });
                        } else {
                          setDialogState(() {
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
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: amountController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Jumlah (Rp)',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        errorText: amountError,
                        prefixText: 'Rp ',
                      ),
                      onChanged: (value) {
                        final amount = double.tryParse(value);
                        if (amount == null || amount <= 0) {
                          setDialogState(() {
                            amountError = 'Jumlah harus lebih dari 0';
                          });
                        } else {
                          setDialogState(() {
                            amountError = null;
                          });
                        }
                      },
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Jumlah tidak boleh kosong';
                        }
                        final amount = double.tryParse(value);
                        if (amount == null) {
                          return 'Jumlah harus berupa angka';
                        }
                        if (amount <= 0) {
                          return 'Jumlah harus lebih dari 0';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Batal'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      final reason = reasonController.text.trim();
                      final amount = double.tryParse(amountController.text);

                      if (amount != null && amount > 0) {
                        _addKasbon(reason, amount);
                        Navigator.pop(context);
                      }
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

  void _addKasbon(String reason, double amount) {
    // Generate ID baru (menggunakan timestamp atau increment dari ID terakhir)
    final newId = _kasbonList.isNotEmpty
        ? (_kasbonList.map((k) => k.id ?? 0).reduce((a, b) => a > b ? a : b) +
              1)
        : 1;

    final newKasbon = Kasbon(
      id: newId,
      employeeId: widget.student.nim,
      employeeName: widget.student.name,
      amount: amount,
      reason: reason,
      requestDate: DateTime.now(),
      status: 'Pending',
    );

    setState(() {
      _kasbonList.insert(0, newKasbon);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Pengajuan kasbon sebesar Rp ${_formatCurrency(amount.toInt())} berhasil ditambahkan',
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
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

  String _formatCurrency(int amount) {
    return NumberFormat('#,###', 'id_ID').format(amount);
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
}
