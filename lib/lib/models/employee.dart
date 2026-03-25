class Employee {
  final String name;
  final String id;
  final List<String> faceImagesBase64;

  Employee({
    required this.name,
    required this.id,
    required this.faceImagesBase64,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'id': id,
    'faceImagesBase64': faceImagesBase64,
  };

  factory Employee.fromJson(Map<String, dynamic> json) => Employee(
    name: json['name'],
    id: json['id'],
    faceImagesBase64: List<String>.from(json['faceImagesBase64']),
  );
}
