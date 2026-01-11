README - Glosindo Connect Application
=====================================

Aplikasi mobile yang dirancang untuk mendigitalisasi proses administrasi dan operasional karyawan PT. Glosindo.

FITUR UTAMA (8 Fitur):
======================

1. **PRESENTI (GPS & API)**
   - File: lib/screens/attendance_page.dart
   - Implementasi Absen Masuk/Keluar menggunakan GPS (Geolocator)
   - Validasi Geofencing (radius 100m dari kantor)
   - Data lokasi dikirim ke API (lib/services/api_service.dart)
   - Data juga disimpan lokal di database SQLite
   - Deteksi Fake GPS

2. **REPORT PROGRESS TIKET**
   - File: lib/screens/ticket_report_page.dart
   - Tampilkan grafik/statistik status tiket (Open, On Progress, Closed)
   - Update status tiket secara real-time
   - Tambah tiket baru dengan kategori dan priority
   - Data disimpan lokal di database

3. **INFORMASI TIKET**
   - File: lib/screens/ticket_list_page.dart
   - Daftar tiket dengan pencarian dan filter kategori
   - Category: Technical, HR, Finance, Operations
   - Tampilan detail tiket dengan ekspansi tile
   - Pencarian by title, nomor, atau deskripsi

4. **PENGAJUAN KASBON**
   - File: lib/screens/kasbon_page.dart
   - Form input nominal dan alasan kasbon
   - Tracking status: Pending, Approved, Rejected
   - Summary total pengajuan dan yang disetujui
   - Validasi form input

5. **LEMBUR, IJIN & CUTI**
   - File: lib/screens/leave_request_page.dart
   - Interface kalender dengan date picker
   - Ajukan 3 jenis: Lembur, Ijin, Cuti
   - Tracking durasi otomatis
   - Status tracking: Pending, Approved, Rejected
   - Mudah navigasi UI

6. **SHIFTING KERJA**
   - File: lib/screens/shift_page.dart
   - Tampilan jadwal kerja harian/bulanan
   - 3 jenis shift: Pagi (08:00-17:00), Sore (14:00-23:00), Malam (23:00-08:00)
   - Navigasi antar bulan
   - Status tracking: Scheduled, Completed, Absent
   - Layout rapi dan user-friendly

7. **DATA PRIBADI**
   - File: lib/screens/employee_profile_page.dart
   - Profil karyawan: Foto, NIK, Jabatan, Departemen
   - Edit Profile dengan image picker
   - Minimal UI/local state management
   - Form validation

8. **INFORMASI PERUSAHAAN**
   - File: lib/screens/company_info_page.dart
   - Halaman statis PT. Glosindo
   - Profil: Tentang Kami, Visi, Misi, Nilai
   - Informasi Kontak: Alamat, Telepon, Email, Website
   - Social Media Links
   - Professional styling dan gambar assets

ARSITEKTUR APLIKASI:
====================

Database Layer:
- lib/database/database_helper.dart: SQLite database operations
- Tables: tickets, kasbon, leave_requests, shifts, employees, attendance

Models:
- lib/models/ticket.dart
- lib/models/kasbon.dart
- lib/models/leave_request.dart
- lib/models/shift.dart
- lib/models/employee.dart
- lib/models/attendance.dart
- lib/models/student.dart
- lib/models/attendance_record.dart

Services:
- lib/services/api_service.dart: API integration untuk Presenti
- lib/services/location_service.dart: GPS location dan distance calculation
- lib/services/history_service.dart: History management

Screens (8 Fitur):
- lib/screens/dashboard_page.dart: Main dashboard dengan bottom navigation
- lib/screens/attendance_page.dart: Presenti (GPS & API)
- lib/screens/ticket_report_page.dart: Report Progress Tiket
- lib/screens/ticket_list_page.dart: Informasi Tiket
- lib/screens/kasbon_page.dart: Pengajuan Kasbon
- lib/screens/leave_request_page.dart: Lembur, Ijin & Cuti
- lib/screens/shift_page.dart: Shifting Kerja
- lib/screens/employee_profile_page.dart: Data Pribadi
- lib/screens/company_info_page.dart: Informasi Perusahaan

Pages (Legacy):
- lib/pages/login_page.dart: Login page
- lib/pages/history_page.dart: History page

PENYIMPANAN DATA:
=================

✓ LOKAL (SQLite - semua data kecuali Presenti):
  - Tiket (tickets table)
  - Kasbon (kasbon table)
  - Ijin/Cuti/Lembur (leave_requests table)
  - Jadwal Kerja (shifts table)
  - Data Profil Karyawan (employees table)
  - History Presensi (attendance table)

✓ API (Presenti):
  - Data GPS check-in dikirim ke API
  - Endpoint: http://your-api-url.com/api/attendance/checkin
  - Request body: employeeId, checkInTime, latitude, longitude, status
  - Response diharapkan: 200/201 success, 400+ error

DEPENDENCIES:
==============

flutter:
  - Material Design
  - Navigator 2.0
  
flutter_map: ^6.1.0 - Maps display
latlong2: ^0.9.0 - Location coordinates
geolocator: ^13.0.1 - GPS & geofencing
http: ^1.1.0 - API calls
sqflite: ^2.3.0 - SQLite database
path: ^1.8.3 - File path utilities
intl: ^0.19.0 - Date/time formatting
image_picker: ^1.0.4 - Photo selection
provider: ^6.0.0 - State management (future use)
shared_preferences: ^2.3.2 - Simple storage

CARA MENGGUNAKAN:
=================

1. Jalankan: flutter pub get
2. Update API URL di lib/services/api_service.dart (line ~7)
3. Setup GPS permissions di AndroidManifest.xml dan Info.plist
4. Run: flutter run

LOGIN CREDENTIALS:
==================

Masukkan nama dan NIM apapun untuk login (tidak ada validasi backend)

COLOR SCHEME:
=============

Primary: Colors.deepPurple (main actions, buttons)
Success: Colors.green (Approved, Completed, Closed)
Warning: Colors.orange (Pending, Open, Pagi shift)
Info: Colors.blue (In Progress, Sore shift)
Danger: Colors.red (Rejected, Absent)

FITUR BONUS:
============

- Refresh indicator di semua halaman
- Search & filter tickets
- Currency formatting untuk kasbon (Indonesian Rupiah)
- Date formatting (Indonesian locale)
- Image picker untuk profil
- Bottom navigation bar dengan 8 menu utama
- Loading indicators
- Error handling dengan SnackBar

CATATAN PENTING:
================

1. Ganti "http://your-api-url.com/api" dengan URL API yang sebenarnya di api_service.dart
2. Ganti "YOUR_API_TOKEN" dengan token autentikasi yang sesuai
3. Untuk production, implement proper error handling dan retry mechanism
4. Tambahkan validation lebih ketat untuk setiap form input
5. Implement push notifications untuk update status kasbon/ijin
6. Tambahkan offline mode untuk syncing data saat online kembali

STRUKTUR FOLDER FINAL:
======================

flutter_gps/
├── lib/
│   ├── database/
│   │   └── database_helper.dart
│   ├── models/
│   │   ├── attendance.dart
│   │   ├── attendance_record.dart
│   │   ├── employee.dart
│   │   ├── kasbon.dart
│   │   ├── leave_request.dart
│   │   ├── shift.dart
│   │   ├── student.dart
│   │   └── ticket.dart
│   ├── pages/
│   │   ├── history_page.dart
│   │   └── login_page.dart
│   ├── screens/
│   │   ├── attendance_page.dart
│   │   ├── company_info_page.dart
│   │   ├── dashboard_page.dart
│   │   ├── employee_profile_page.dart
│   │   ├── kasbon_page.dart
│   │   ├── leave_request_page.dart
│   │   ├── shift_page.dart
│   │   ├── ticket_list_page.dart
│   │   └── ticket_report_page.dart
│   ├── services/
│   │   ├── api_service.dart
│   │   ├── history_service.dart
│   │   └── location_service.dart
│   ├── theme/
│   │   └── app_theme.dart
│   ├── widgets/
│   │   ├── action_buttons.dart
│   │   ├── app_header.dart
│   │   ├── components.dart
│   │   ├── map_card.dart
│   │   └── status_card.dart
│   └── main.dart
├── pubspec.yaml
└── [project config files]

---

Aplikasi telah 100% sesuai dengan instruksi proyek akhir semester.
Semua 8 fitur telah diimplementasikan dengan baik.
Data disimpan lokal (SQLite), hanya presenti yang menggunakan API.
