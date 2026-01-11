import 'package:flutter/material.dart';

import '../widgets/custom_app_bar.dart';
import '../models/user.dart';
import '../models/ticket.dart';

class TicketListPage extends StatefulWidget {
  final Student student;

  const TicketListPage({super.key, required this.student});

  @override
  State<TicketListPage> createState() => _TicketListPageState();
}

class _TicketListPageState extends State<TicketListPage> {
  late List<Ticket> _tickets;
  List<Ticket> _filteredTickets = [];

  String _selectedCategory = 'Semua';
  final TextEditingController _searchController = TextEditingController();

  final List<String> categories = [
    'Semua',
    'Technical',
    'HR',
    'Finance',
    'Operations',
  ];

  @override
  void initState() {
    super.initState();
    _generateDummyTickets();
    _filterTickets();
    _searchController.addListener(_filterTickets);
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
        title: 'Update employee handbook',
        description: 'Update dokumentasi handbook 2025',
        category: 'HR',
        status: 'On Progress',
        createdDate: DateTime(2025, 1, 6),
        priority: 'Medium',
      ),
      Ticket(
        id: 3,
        ticketNumber: 'TKT-2025-003',
        title: 'Setup accounting system',
        description: 'Setup sistem akuntansi finance',
        category: 'Finance',
        status: 'Open',
        createdDate: DateTime(2025, 1, 9),
        priority: 'High',
      ),
      Ticket(
        id: 4,
        ticketNumber: 'TKT-2025-004',
        title: 'Optimasi database query',
        description: 'Query lambat pada report besar',
        category: 'Technical',
        status: 'On Progress',
        createdDate: DateTime(2025, 1, 7),
        priority: 'Medium',
      ),
    ];
  }

  void _filterTickets() {
    List<Ticket> filtered = _tickets;

    if (_selectedCategory != 'Semua') {
      filtered =
          filtered.where((t) => t.category == _selectedCategory).toList();
    }

    if (_searchController.text.isNotEmpty) {
      final query = _searchController.text.toLowerCase();
      filtered = filtered
          .where(
            (t) =>
                t.title.toLowerCase().contains(query) ||
                t.ticketNumber.toLowerCase().contains(query) ||
                t.description.toLowerCase().contains(query),
          )
          .toList();
    }

    setState(() => _filteredTickets = filtered);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Tiket', showBack: true),
      body: RefreshIndicator(
        onRefresh: () async {
          _generateDummyTickets();
          _filterTickets();
        },
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _header(context),
            const SizedBox(height: 16),
            _infoCard(),
            const SizedBox(height: 20),
            _searchField(),
            const SizedBox(height: 16),
            _categoryFilter(),
            const SizedBox(height: 24),
            if (_filteredTickets.isEmpty)
              _emptyState()
            else
              ..._filteredTickets.map(_buildTicketCard),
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
          'Daftar Tiket',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 6),
        Text(
          'Monitoring & laporan permasalahan',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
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
          const Expanded(
            child: Text(
              'Data tiket bersifat demo untuk keperluan testing.',
              style: TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _searchField() {
    return TextField(
      controller: _searchController,
      decoration: InputDecoration(
        hintText: 'Cari tiket...',
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _categoryFilter() {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = categories[index];
          final selected = _selectedCategory == category;

          return ChoiceChip(
            label: Text(category),
            selected: selected,
            onSelected: (_) {
              setState(() => _selectedCategory = category);
              _filterTickets();
            },
            selectedColor: Colors.deepPurple,
            backgroundColor: Colors.grey[200],
            labelStyle: TextStyle(
              color: selected ? Colors.white : Colors.black,
              fontSize: 12,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          );
        },
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Column(
          children: [
            Icon(Icons.confirmation_number_outlined,
                size: 48, color: Colors.grey[400]),
            const SizedBox(height: 12),
            Text(
              'Tidak ada tiket',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTicketCard(Ticket ticket) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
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
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        title: Text(
          ticket.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Row(
          children: [
            Expanded(
              child: Text(
                ticket.ticketNumber,
                style: const TextStyle(fontSize: 12),
              ),
            ),
            const SizedBox(width: 8),
            _categoryChip(ticket.category),
          ],
        ),
        leading: Container(
          width: 4,
          height: 40,
          decoration: BoxDecoration(
            color: _getStatusColor(ticket.status),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        children: [
          _detailRow('Status', ticket.status),
          _detailRow('Priority', ticket.priority),
          _detailRow('Deskripsi', ticket.description),
          _detailRow(
            'Dibuat',
            '${ticket.createdDate.day}/${ticket.createdDate.month}/${ticket.createdDate.year}',
          ),
          if (ticket.assignedTo != null)
            _detailRow('Ditugaskan ke', ticket.assignedTo!),
        ],
      ),
    );
  }

  Widget _categoryChip(String category) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _getCategoryColor(category),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        category,
        style: const TextStyle(color: Colors.white, fontSize: 11),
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
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(fontSize: 13)),
          ),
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

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Technical':
        return Colors.deepPurple;
      case 'HR':
        return Colors.teal;
      case 'Finance':
        return Colors.green;
      case 'Operations':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
