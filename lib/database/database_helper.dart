import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/ticket.dart';
import '../models/kasbon.dart';
import '../models/leave_request.dart';
import '../models/shift.dart';
import '../models/employee.dart';
import '../models/attendance.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() {
    return _instance;
  }

  DatabaseHelper._internal();

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'glosindo_connect.db');
    return openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    // Tickets table
    await db.execute('''
      CREATE TABLE tickets(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        ticketNumber TEXT NOT NULL UNIQUE,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        category TEXT NOT NULL,
        status TEXT NOT NULL,
        createdDate TEXT NOT NULL,
        updatedDate TEXT,
        priority TEXT NOT NULL,
        assignedTo TEXT
      )
    ''');

    // Kasbon table
    await db.execute('''
      CREATE TABLE kasbon(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        employeeId TEXT NOT NULL,
        employeeName TEXT NOT NULL,
        amount REAL NOT NULL,
        reason TEXT NOT NULL,
        requestDate TEXT NOT NULL,
        status TEXT NOT NULL,
        approvalDate TEXT,
        approverName TEXT,
        notes TEXT
      )
    ''');

    // Leave requests table
    await db.execute('''
      CREATE TABLE leave_requests(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        employeeId TEXT NOT NULL,
        employeeName TEXT NOT NULL,
        type TEXT NOT NULL,
        startDate TEXT NOT NULL,
        endDate TEXT NOT NULL,
        reason TEXT NOT NULL,
        status TEXT NOT NULL,
        requestDate TEXT NOT NULL,
        approvalDate TEXT,
        approverName TEXT,
        notes TEXT
      )
    ''');

    // Shifts table
    await db.execute('''
      CREATE TABLE shifts(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        employeeId TEXT NOT NULL,
        employeeName TEXT NOT NULL,
        date TEXT NOT NULL,
        shiftType TEXT NOT NULL,
        startTime TEXT NOT NULL,
        endTime TEXT NOT NULL,
        status TEXT NOT NULL
      )
    ''');

    // Employees table
    await db.execute('''
      CREATE TABLE employees(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        employeeId TEXT NOT NULL UNIQUE,
        name TEXT NOT NULL,
        nik TEXT NOT NULL UNIQUE,
        position TEXT NOT NULL,
        department TEXT NOT NULL,
        email TEXT NOT NULL,
        phone TEXT NOT NULL,
        photoPath TEXT,
        joinDate TEXT NOT NULL,
        lastUpdated TEXT
      )
    ''');

    // Attendance table
    await db.execute('''
      CREATE TABLE attendance(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        employeeId TEXT NOT NULL,
        employeeName TEXT NOT NULL,
        date TEXT NOT NULL,
        checkInTime TEXT NOT NULL,
        checkOutTime TEXT,
        checkInLatitude REAL NOT NULL,
        checkInLongitude REAL NOT NULL,
        checkOutLatitude REAL,
        checkOutLongitude REAL,
        status TEXT NOT NULL,
        isGeofenced INTEGER NOT NULL
      )
    ''');
  }

  // ===== TICKET OPERATIONS =====
  Future<int> insertTicket(Ticket ticket) async {
    final db = await database;
    return await db.insert('tickets', ticket.toMap());
  }

  Future<List<Ticket>> getAllTickets() async {
    final db = await database;
    final result = await db.query('tickets', orderBy: 'createdDate DESC');
    return result.map((map) => Ticket.fromMap(map)).toList();
  }

  Future<List<Ticket>> getTicketsByStatus(String status) async {
    final db = await database;
    final result = await db.query(
      'tickets',
      where: 'status = ?',
      whereArgs: [status],
      orderBy: 'createdDate DESC',
    );
    return result.map((map) => Ticket.fromMap(map)).toList();
  }

  Future<List<Ticket>> getTicketsByCategory(String category) async {
    final db = await database;
    final result = await db.query(
      'tickets',
      where: 'category = ?',
      whereArgs: [category],
      orderBy: 'createdDate DESC',
    );
    return result.map((map) => Ticket.fromMap(map)).toList();
  }

  Future<List<Ticket>> searchTickets(String query) async {
    final db = await database;
    final result = await db.query(
      'tickets',
      where: 'title LIKE ? OR description LIKE ? OR ticketNumber LIKE ?',
      whereArgs: ['%$query%', '%$query%', '%$query%'],
      orderBy: 'createdDate DESC',
    );
    return result.map((map) => Ticket.fromMap(map)).toList();
  }

  Future<int> updateTicket(Ticket ticket) async {
    final db = await database;
    return await db.update(
      'tickets',
      ticket.toMap(),
      where: 'id = ?',
      whereArgs: [ticket.id],
    );
  }

  Future<int> deleteTicket(int id) async {
    final db = await database;
    return await db.delete('tickets', where: 'id = ?', whereArgs: [id]);
  }

  // ===== KASBON OPERATIONS =====
  Future<int> insertKasbon(Kasbon kasbon) async {
    final db = await database;
    return await db.insert('kasbon', kasbon.toMap());
  }

  Future<List<Kasbon>> getAllKasbon() async {
    final db = await database;
    final result = await db.query('kasbon', orderBy: 'requestDate DESC');
    return result.map((map) => Kasbon.fromMap(map)).toList();
  }

  Future<List<Kasbon>> getKasbonByStatus(String status) async {
    final db = await database;
    final result = await db.query(
      'kasbon',
      where: 'status = ?',
      whereArgs: [status],
      orderBy: 'requestDate DESC',
    );
    return result.map((map) => Kasbon.fromMap(map)).toList();
  }

  Future<List<Kasbon>> getKasbonByEmployee(String employeeId) async {
    final db = await database;
    final result = await db.query(
      'kasbon',
      where: 'employeeId = ?',
      whereArgs: [employeeId],
      orderBy: 'requestDate DESC',
    );
    return result.map((map) => Kasbon.fromMap(map)).toList();
  }

  Future<int> updateKasbon(Kasbon kasbon) async {
    final db = await database;
    return await db.update(
      'kasbon',
      kasbon.toMap(),
      where: 'id = ?',
      whereArgs: [kasbon.id],
    );
  }

  // ===== LEAVE REQUEST OPERATIONS =====
  Future<int> insertLeaveRequest(LeaveRequest request) async {
    final db = await database;
    return await db.insert('leave_requests', request.toMap());
  }

  Future<List<LeaveRequest>> getAllLeaveRequests() async {
    final db = await database;
    final result = await db.query(
      'leave_requests',
      orderBy: 'requestDate DESC',
    );
    return result.map((map) => LeaveRequest.fromMap(map)).toList();
  }

  Future<List<LeaveRequest>> getLeaveRequestsByType(String type) async {
    final db = await database;
    final result = await db.query(
      'leave_requests',
      where: 'type = ?',
      whereArgs: [type],
      orderBy: 'requestDate DESC',
    );
    return result.map((map) => LeaveRequest.fromMap(map)).toList();
  }

  Future<List<LeaveRequest>> getLeaveRequestsByEmployee(
    String employeeId,
  ) async {
    final db = await database;
    final result = await db.query(
      'leave_requests',
      where: 'employeeId = ?',
      whereArgs: [employeeId],
      orderBy: 'requestDate DESC',
    );
    return result.map((map) => LeaveRequest.fromMap(map)).toList();
  }

  Future<int> updateLeaveRequest(LeaveRequest request) async {
    final db = await database;
    return await db.update(
      'leave_requests',
      request.toMap(),
      where: 'id = ?',
      whereArgs: [request.id],
    );
  }

  // ===== SHIFT OPERATIONS =====
  Future<int> insertShift(Shift shift) async {
    final db = await database;
    return await db.insert('shifts', shift.toMap());
  }

  Future<List<Shift>> getAllShifts() async {
    final db = await database;
    final result = await db.query('shifts', orderBy: 'date DESC');
    return result.map((map) => Shift.fromMap(map)).toList();
  }

  Future<List<Shift>> getShiftsByEmployee(String employeeId) async {
    final db = await database;
    final result = await db.query(
      'shifts',
      where: 'employeeId = ?',
      whereArgs: [employeeId],
      orderBy: 'date DESC',
    );
    return result.map((map) => Shift.fromMap(map)).toList();
  }

  Future<List<Shift>> getShiftsByDate(DateTime date) async {
    final db = await database;
    final dateStr = date.toIso8601String().split('T')[0];
    final result = await db.query(
      'shifts',
      where: 'date = ?',
      whereArgs: [dateStr],
    );
    return result.map((map) => Shift.fromMap(map)).toList();
  }

  Future<int> updateShift(Shift shift) async {
    final db = await database;
    return await db.update(
      'shifts',
      shift.toMap(),
      where: 'id = ?',
      whereArgs: [shift.id],
    );
  }

  // ===== EMPLOYEE OPERATIONS =====
  Future<int> insertEmployee(Employee employee) async {
    final db = await database;
    return await db.insert('employees', employee.toMap());
  }

  Future<Employee?> getEmployeeById(String employeeId) async {
    final db = await database;
    final result = await db.query(
      'employees',
      where: 'employeeId = ?',
      whereArgs: [employeeId],
    );
    if (result.isEmpty) return null;
    return Employee.fromMap(result.first);
  }

  Future<List<Employee>> getAllEmployees() async {
    final db = await database;
    final result = await db.query('employees', orderBy: 'name');
    return result.map((map) => Employee.fromMap(map)).toList();
  }

  Future<int> updateEmployee(Employee employee) async {
    final db = await database;
    return await db.update(
      'employees',
      employee.toMap(),
      where: 'employeeId = ?',
      whereArgs: [employee.employeeId],
    );
  }

  // ===== ATTENDANCE OPERATIONS =====
  Future<int> insertAttendance(Attendance attendance) async {
    final db = await database;
    return await db.insert('attendance', attendance.toMap());
  }

  Future<List<Attendance>> getAttendanceByEmployee(String employeeId) async {
    final db = await database;
    final result = await db.query(
      'attendance',
      where: 'employeeId = ?',
      whereArgs: [employeeId],
      orderBy: 'date DESC',
    );
    return result.map((map) => Attendance.fromMap(map)).toList();
  }

  Future<Attendance?> getTodayAttendance(String employeeId) async {
    final db = await database;
    final today = DateTime.now().toIso8601String().split('T')[0];
    final result = await db.query(
      'attendance',
      where: 'employeeId = ? AND date = ?',
      whereArgs: [employeeId, today],
    );
    if (result.isEmpty) return null;
    return Attendance.fromMap(result.first);
  }

  Future<int> updateAttendance(Attendance attendance) async {
    final db = await database;
    return await db.update(
      'attendance',
      attendance.toMap(),
      where: 'id = ?',
      whereArgs: [attendance.id],
    );
  }

  Future<void> clearDatabase() async {
    final db = await database;
    await db.delete('tickets');
    await db.delete('kasbon');
    await db.delete('leave_requests');
    await db.delete('shifts');
    await db.delete('employees');
    await db.delete('attendance');
  }
}
