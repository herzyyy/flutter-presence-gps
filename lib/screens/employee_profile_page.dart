import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../models/user.dart';
import '../models/employee.dart';

class EmployeeProfilePage extends StatefulWidget {
  final Student student;

  const EmployeeProfilePage({super.key, required this.student});

  @override
  State<EmployeeProfilePage> createState() => _EmployeeProfilePageState();
}

class _EmployeeProfilePageState extends State<EmployeeProfilePage> {
  Employee? _employee;
  bool _isEditing = false;
  File? _selectedImage;

  final _nameController = TextEditingController();
  final _nikController = TextEditingController();
  final _positionController = TextEditingController();
  final _departmentController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadDummyEmployee();
  }

  void _loadDummyEmployee() {
    _employee = Employee(
      id: 1,
      employeeId: widget.student.nim,
      name: widget.student.name,
      nik: '1234567890123456',
      position: 'Software Engineer',
      department: 'IT',
      email:
          '${widget.student.name.toLowerCase().replaceAll(' ', '.')}@glosindo.com',
      phone: '+62 812 3456 7890',
      photoPath: null,
      joinDate: DateTime(2023, 1, 15),
      lastUpdated: DateTime.now(),
    );

    _nameController.text = _employee!.name;
    _nikController.text = _employee!.nik;
    _positionController.text = _employee!.position;
    _departmentController.text = _employee!.department;
    _emailController.text = _employee!.email;
    _phoneController.text = _employee!.phone;
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);

    if (file != null) {
      setState(() => _selectedImage = File(file.path));
    }
  }

  Future<void> _saveProfile() async {
    // Validasi form
    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nama tidak boleh kosong'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (_nikController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('NIK tidak boleh kosong'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (_emailController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Email tidak boleh kosong'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Validasi format email sederhana
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(_emailController.text.trim())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Format email tidak valid'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Update employee data secara dummy
    setState(() {
      _employee = Employee(
        id: _employee?.id,
        employeeId: _employee!.employeeId,
        name: _nameController.text.trim(),
        nik: _nikController.text.trim(),
        position: _positionController.text.trim(),
        department: _departmentController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        photoPath: _selectedImage?.path ?? _employee?.photoPath,
        joinDate: _employee!.joinDate,
        lastUpdated: DateTime.now(),
      );
      _isEditing = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Profil berhasil diperbarui'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        _loadDummyEmployee();
        setState(() {});
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _infoBanner(),
            const SizedBox(height: 20),
            _header(),
            const SizedBox(height: 24),
            _isEditing ? _editForm() : _profileView(),
          ],
        ),
      ),
    );
  }

  // ================= UI =================

  Widget _infoBanner() {
    return Container(
      padding: const EdgeInsets.all(12),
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
              'Data profil bersifat demo untuk keperluan UI/UX testing.',
              style: TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _header() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Profil Karyawan', style: Theme.of(context).textTheme.titleLarge),
        if (!_isEditing)
          TextButton.icon(
            onPressed: () => setState(() => _isEditing = true),
            icon: const Icon(Icons.edit_outlined),
            label: const Text('Edit'),
          ),
      ],
    );
  }

  Widget _profileView() {
    if (_employee == null) {
      return const Center(child: Text('Profil tidak tersedia'));
    }

    return Column(
      children: [
        _avatar(),
        if (_employee!.lastUpdated != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              'Terakhir diupdate: ${DateFormat('dd/MM/yyyy HH:mm').format(_employee!.lastUpdated!)}',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
          ),
        const SizedBox(height: 24),
        _infoCard('Nama', _employee!.name),
        _infoCard('NIK', _employee!.nik),
        _infoCard('Posisi', _employee!.position),
        _infoCard('Departemen', _employee!.department),
        _infoCard('Email', _employee!.email),
        _infoCard('Telepon', _employee!.phone),
      ],
    );
  }

  Widget _editForm() {
    return Column(
      children: [
        GestureDetector(onTap: _pickImage, child: _avatar(editable: true)),
        const SizedBox(height: 24),
        _input(_nameController, 'Nama', required: true),
        _input(_nikController, 'NIK', required: true),
        _input(_positionController, 'Posisi'),
        _input(_departmentController, 'Departemen'),
        _input(_emailController, 'Email', required: true, isEmail: true),
        _input(_phoneController, 'Telepon'),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  // Reset ke data asli
                  _nameController.text = _employee!.name;
                  _nikController.text = _employee!.nik;
                  _positionController.text = _employee!.position;
                  _departmentController.text = _employee!.department;
                  _emailController.text = _employee!.email;
                  _phoneController.text = _employee!.phone;
                  setState(() {
                    _isEditing = false;
                    _selectedImage = null;
                  });
                },
                child: const Text('Batal'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: _saveProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Simpan'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _avatar({bool editable = false}) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        CircleAvatar(
          radius: 56,
          backgroundColor: Colors.grey.shade200,
          backgroundImage: _selectedImage != null
              ? FileImage(_selectedImage!)
              : (_employee?.photoPath != null
                    ? FileImage(File(_employee!.photoPath!))
                    : null),
          child: _selectedImage == null && _employee?.photoPath == null
              ? const Icon(Icons.person, size: 56, color: Colors.grey)
              : null,
        ),
        if (editable)
          Container(
            padding: const EdgeInsets.all(6),
            decoration: const BoxDecoration(
              color: Colors.deepPurple,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.camera_alt, color: Colors.white, size: 18),
          ),
      ],
    );
  }

  Widget _infoCard(String label, String value) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
          ),
        ],
      ),
    );
  }

  Widget _input(
    TextEditingController controller,
    String label, {
    bool required = false,
    bool isEmail = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType: isEmail ? TextInputType.emailAddress : TextInputType.text,
        decoration: InputDecoration(
          labelText: label + (required ? ' *' : ''),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        validator: (value) {
          if (required && (value == null || value.trim().isEmpty)) {
            return '$label tidak boleh kosong';
          }
          if (isEmail && value != null && value.trim().isNotEmpty) {
            final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
            if (!emailRegex.hasMatch(value.trim())) {
              return 'Format email tidak valid';
            }
          }
          return null;
        },
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nikController.dispose();
    _positionController.dispose();
    _departmentController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }
}
