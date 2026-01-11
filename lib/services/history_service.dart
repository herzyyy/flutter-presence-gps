import '../models/attendance.dart';
import '../database/database_helper.dart';

class HistoryService {
  static final _dbHelper = DatabaseHelper();

  // Fetch all attendance records
  static Future<List<Attendance>> fetchRecords() async {
    try {
      final attendances = await _dbHelper.getAttendanceByEmployee('');
      return attendances;
    } catch (e) {
      print('Error fetching records: $e');
      return [];
    }
  }

  // Fetch attendance records for specific employee
  static Future<List<Attendance>> fetchRecordsByEmployee(
    String employeeId,
  ) async {
    try {
      return await _dbHelper.getAttendanceByEmployee(employeeId);
    } catch (e) {
      print('Error fetching records: $e');
      return [];
    }
  }

  // Add record (now delegates to database)
  static Future<void> addRecord(Attendance record) async {
    try {
      await _dbHelper.insertAttendance(record);
    } catch (e) {
      print('Error adding record: $e');
    }
  }

  // Clear all attendance records
  static Future<void> clear() async {
    try {
      // Clear only attendance table, not all tables
      final db = await _dbHelper.database;
      await db.delete('attendance');
    } catch (e) {
      print('Error clearing records: $e');
    }
  }
}
