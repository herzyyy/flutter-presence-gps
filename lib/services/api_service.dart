import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/attendance.dart';

class ApiService {
  static const String baseUrl =
      'https://python-flask-api-presence-production-9f8b.up.railway.app/api';
  static const String attendanceEndpoint = '$baseUrl/attendance';

  // Ganti dengan URL API Anda yang sebenarnya
  static Future<bool> submitAttendance(Attendance attendance) async {
    try {
      final response = await http.post(
        Uri.parse('$attendanceEndpoint/checkin'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization':
              'Bearer YOUR_API_TOKEN', // Ganti dengan token yang sesuai
        },
        body: jsonEncode({
          'employeeId': attendance.employeeId,
          'employeeName': attendance.employeeName,
          'date': attendance.date.toIso8601String(),
          'checkInTime': attendance.checkInTime.toIso8601String(),
          'latitude': attendance.checkInLatitude,
          'longitude': attendance.checkInLongitude,
          'isGeofenced': attendance.isGeofenced,
          'status': attendance.status,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        print('Failed to submit attendance: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      print('Error submitting attendance: $e');
      return false;
    }
  }

  static Future<bool> submitCheckOut(
    int attendanceId,
    double latitude,
    double longitude,
  ) async {
    try {
      final response = await http.put(
        Uri.parse('$attendanceEndpoint/$attendanceId/checkout'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer YOUR_API_TOKEN',
        },
        body: jsonEncode({
          'checkOutTime': DateTime.now().toIso8601String(),
          'latitude': latitude,
          'longitude': longitude,
        }),
      );

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      print('Error submitting checkout: $e');
      return false;
    }
  }

  static Future<bool> submitCheckout(Attendance attendance) async {
    try {
      final response = await http.post(
        Uri.parse('$attendanceEndpoint/checkout'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization':
              'Bearer YOUR_API_TOKEN', // Ganti dengan token yang sesuai
        },
        body: jsonEncode({
          'employeeId': attendance.employeeId,
          'employeeName': attendance.employeeName,
          'date': attendance.date.toIso8601String(),
          'checkInTime': attendance.checkInTime.toIso8601String(),
          'checkOutTime': attendance.checkOutTime?.toIso8601String(),
          'checkInLatitude': attendance.checkInLatitude,
          'checkInLongitude': attendance.checkInLongitude,
          'checkOutLatitude': attendance.checkOutLatitude,
          'checkOutLongitude': attendance.checkOutLongitude,
          'status': attendance.status,
          'isGeofenced': attendance.isGeofenced,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        print('Failed to submit checkout: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      print('Error submitting checkout: $e');
      return false;
    }
  }

  static Future<List<Attendance>> getAttendanceHistory(
    String employeeId,
  ) async {
    try {
      final response = await http.get(
        Uri.parse('$attendanceEndpoint/employee/$employeeId'),
        headers: {'Authorization': 'Bearer YOUR_API_TOKEN'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Attendance.fromMap(json)).toList();
      }
      return [];
    } catch (e) {
      print('Error fetching attendance history: $e');
      return [];
    }
  }
}
