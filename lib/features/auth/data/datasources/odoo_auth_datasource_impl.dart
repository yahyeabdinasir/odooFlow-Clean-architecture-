import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:cleanodoo/features/auth/data/datasources/odoo_auth_datasource.dart';
import 'package:cleanodoo/features/auth/data/models/employee_model.dart';

import 'firebase_auth_datasource.dart';

class OdooAuthDataSourceImpl
    implements OdooAuthDatasource {
  final http.Client client;

  OdooAuthDataSourceImpl(this.client);

  @override
  Future<EmpoloyeeModel?> getEmployeeByEmail(String email) async {
    final response = await client.post(
      Uri.parse("https://your-odoo-url/api/employee/by-email"),
      headers: {'Content-type': 'application/json'},
      body: json.encode({'email': email}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['success'] == true) {
        return EmpoloyeeModel.fromJson(data['data']);
      }

      return null;
    }
  }

    @override
    Future<void> saveFirebaseUid({
      required int employeeId,
      required String firebaseUid,
    }) async {
      await client.post(
        Uri.parse('https://your-odoo-url/api/save-firebase-uid'),
        headers: {"Content-type": "application/json"},
        body: json.encode({
          "employeeId": employeeId,
          "firebaseUid": firebaseUid,
        }),
      );
    }
  }
