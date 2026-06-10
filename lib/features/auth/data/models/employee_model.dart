import 'dart:convert';

import 'package:cleanodoo/features/auth/domain/entities/employee.dart';

class EmpoloyeeModel extends Empoyee {
  EmpoloyeeModel({
    required super.id,
    required super.name,
    required super.email,
    super.firebaseIuid,
  });


  factory EmpoloyeeModel.fromJson(Map<String, dynamic> json){
    return EmpoloyeeModel(
        id: json['id'],
        name: json['name'],
        email: json['email'],
      firebaseIuid : json['firebaseIuid']
    );
  }


  Map<String, dynamic> tojson() {
    return {
      'id': id,
      'name': name,
      'email': email ,
      'firebaseIuid' : firebaseIuid,
    };
  }

}