import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/employee.dart';

class StorageService {
  static const String _employeesKey = 'employees';

  Future<void> saveEmployee(Employee employee) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> employeesList = prefs.getStringList(_employeesKey) ?? [];
    employeesList.add(jsonEncode(employee.toJson()));
    await prefs.setStringList(_employeesKey, employeesList);
  }

  Future<List<Employee>> getEmployees() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> employeesList = prefs.getStringList(_employeesKey) ?? [];
    return employeesList
        .map((e) => Employee.fromJson(jsonDecode(e)))
        .toList();
  }

  Future<void> updateEmployees(List<Employee> employees) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> employeesList = employees
        .map((e) => jsonEncode(e.toJson()))
        .toList();
    await prefs.setStringList(_employeesKey, employeesList);
  }
}
