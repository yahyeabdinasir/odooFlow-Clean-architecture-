import 'dart:convert';

import 'package:cleanodoo/features/auth/domain/entities/employee.dart';

class EmpoloyeeModel extends Employee {
  EmpoloyeeModel({
    required super.id,
    required super.name,
    required super.email,
    super.firebaseUid,
  });


  factory EmpoloyeeModel.fromJson(Map<String, dynamic> json){
    return EmpoloyeeModel(
        id: json['id'],
        name: json['name'],
        email: json['email'],
      firebaseUid : json['firebaseUid']
    );
  }


  Map<String, dynamic> tojson() {
    return {
      'id': id,
      'name': name,
      'email': email ,
      'firebaseUid' : firebaseUid,
    };
  }

}