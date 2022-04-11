import 'dart:convert';

List<Doctor> DocFromJson(String str) =>
    List<Doctor>.from(json.decode(str).map((x) => Doctor.fromJson(x)));

String DocToJson(List<Doctor> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Doctor {
  String id;
  String name;
  String qualification;
  String hospital;
  String email;
  String contact;
  String image;
  String department;

  Doctor({
    required this.id,
    required this.name,
    required this.qualification,
    required this.hospital,
    required this.email,
    required this.contact,
    required this.image,
    required this.department,
  });

  factory Doctor.fromJson(Map<String, dynamic> json) => Doctor(
        id: json["id"],
        name: json["name"],
        qualification: json["qualification"],
        hospital: json["hospital"],
        email: json["email"],
        contact: json["contact"],
        image: json["image"],
        department: json["department"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "qualification": qualification,
        "hospital": hospital,
        "email": email,
        "contact": contact,
        "image": image,
        "department": department,
      };
}
