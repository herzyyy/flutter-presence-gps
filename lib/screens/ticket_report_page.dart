import 'package:flutter/material.dart';
import '../models/user.dart';
import '../widgets/custom_app_bar.dart';
import '../models/ticket.dart';

class TicketReportPage extends StatefulWidget {
  final Student student;

  const TicketReportPage({super.key, required this.student});

  @override
  State<TicketReportPage> createState() => _TicketReportPageState();
}

class _TicketReportPageState extends State<TicketReportPage> {
  late List<Ticket> _tickets;

  @override
  void initState() {
    super.initState();
    _generateDummyTickets();
  }

  void _generateDummyTickets() {
    _tickets = [
      Ticket(
        id: 1,
        ticketNumber: 'TKT-2025-001',
        title: 'Bug di halaman login',
        description: 'User tidak bisa login dengan email tertentu',
        category: 'Technical',
        status: 'Closed',
        createdDate: DateTime(2025, 1, 5),
        updatedDate: DateTime(2025, 1, 8),
        priority: 'High',
      ),
      Ticket(
        id: 2,
        ticketNumber: 'TKT-2025-002',
        title: 'Update dokumentasi employee handbook',
        description: 'Perlu update dokumentasi handbook untuk 2025',
        category: 'HR',
        status: 'On Progress',
        createdDate: DateTime(2025, 1, 6),
        priority: 'Medium',
      ),
      Ticket(
        id: 3,
        ticketNumber: 'TKT-2025-003',
        title: 'Setup accounting system',
        description: 'Setup sistem akuntansi untuk departemen finance',
        category: 'Finance',
        status: 'Open',
        createdDate: DateTime(2025, 1, 9),
        priority: 'High',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final openCount = _tickets.where((t) => t.status == 'Open').length;
    final progressCount = _tickets
        .where((t) => t.status == 'On Progress')
        .length;
    final closedCount = _tickets.where((t) => t.status == 'Closed').length;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      appBar: const CustomAppBar(title: 'Ticket Report', showBack: true),
      body: RefreshIndicator(
        onRefresh: () async {
          _generateDummyTickets();
          setState(() {});
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Progress Overview',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              _infoBanner(),
              const SizedBox(height: 20),

              /// Status summary
              Row(
                children: [
                  _statusCard('Open', openCount, Colors.orange),
                  const SizedBox(width: 12),
                  _statusCard('Progress', progressCount, Colors.blue),
                  const SizedBox(width: 12),
                  _statusCard('Closed', closedCount, Colors.green),
                ],
              ),

              const SizedBox(height: 24),

              /// Add ticket
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _showAddTicketDialog,
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Tambah Tiket'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 2,
                  ),
                ),
              ),

              const SizedBox(height: 32),

              Text(
                'Daftar Tiket',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),

              if (_tickets.isEmpty)
                const Center(child: Text('Belum ada tiket'))
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _tickets.length,
                  itemBuilder: (context, index) => _ticketCard(_tickets[index]),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// ================= COMPONENTS =================

  Widget _infoBanner() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.deepPurple.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Text(
        'Data tiket bersifat demo untuk keperluan UI & testing.',
        style: TextStyle(fontSize: 12),
      ),
    );
  }

  Widget _statusCard(String label, int count, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              count.toString(),
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _ticketCard(Ticket ticket) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        title: Text(
          ticket.title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          '${ticket.ticketNumber} • ${ticket.category}',
          style: const TextStyle(fontSize: 12),
        ),
        trailing: _statusChip(ticket.status),
        onTap: () => _showTicketDetail(ticket),
      ),
    );
  }

  Widget _statusChip(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: _getStatusColor(status).withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 11,
          color: _getStatusColor(status),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  /// ================= MODAL =================

  void _showTicketDetail(Ticket ticket) {
    String selectedStatus = ticket.status;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      isScrollControlled: true,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Detail Tiket',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  _detailRow('Nomor', ticket.ticketNumber),
                  _detailRow('Judul', ticket.title),
                  _detailRow('Kategori', ticket.category),
                  _detailRow('Priority', ticket.priority),
                  _detailRow('Deskripsi', ticket.description),
                  const SizedBox(height: 16),

                  // Status selector
                  const Text(
                    'Status',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButton<String>(
                      value: selectedStatus,
                      isExpanded: true,
                      underline: const SizedBox(),
                      items: ['Open', 'On Progress', 'Closed']
                          .map(
                            (status) => DropdownMenuItem(
                              value: status,
                              child: Text(status),
                            ),
                          )
                          .toList(),
                      onChanged: (newStatus) {
                        if (newStatus != null) {
                          setModalState(() {
                            selectedStatus = newStatus;
                          });
                        }
                      },
                    ),
                  ),

                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('Batal'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            _updateTicketStatus(ticket, selectedStatus);
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('Update Status'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _updateTicketStatus(Ticket ticket, String newStatus) {
    setState(() {
      final index = _tickets.indexWhere((t) => t.id == ticket.id);
      if (index != -1) {
        // Buat tiket baru dengan status yang diupdate
        _tickets[index] = Ticket(
          id: ticket.id,
          ticketNumber: ticket.ticketNumber,
          title: ticket.title,
          description: ticket.description,
          category: ticket.category,
          status: newStatus,
          createdDate: ticket.createdDate,
          updatedDate: DateTime.now(),
          priority: ticket.priority,
          assignedTo: ticket.assignedTo,
        );
      }
    });

    // Tampilkan snackbar konfirmasi
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Status tiket berhasil diupdate menjadi: $newStatus'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showAddTicketDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Tambah Tiket'),
        content: const Text(
          'Fitur ini hanya demo untuk tampilan UI.',
          style: TextStyle(fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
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
      case 'Open':
        return Colors.orange;
      case 'On Progress':
        return Colors.blue;
      case 'Closed':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}
