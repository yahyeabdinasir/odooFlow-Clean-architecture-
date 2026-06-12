class Employee {
  final int id;

  final String name;

  final String email;

  final String? firebaseUid;


  Employee({
    required this.id,
    required this.name,
    required this.email,
    this.firebaseUid,


  });


}