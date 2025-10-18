// To parse this JSON data, do
//
//     final modelListPegawai = modelListPegawaiFromJson(jsonString);

import 'dart:convert';

ModelListPegawai modelListPegawaiFromJson(String str) => ModelListPegawai.fromJson(json.decode(str));

String modelListPegawaiToJson(ModelListPegawai data) => json.encode(data.toJson());

class ModelListPegawai {
    bool isSuccess;
    String message;
    List<Datum> data;

    ModelListPegawai({
        required this.isSuccess,
        required this.message,
        required this.data,
    });

    factory ModelListPegawai.fromJson(Map<String, dynamic> json) => ModelListPegawai(
        isSuccess: json["isSuccess"],
        message: json["message"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "isSuccess": isSuccess,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
    };
}

class Datum {
    String id;
    String name;
    String position;
    String phone;
    String email;
    String address;
    DateTime createdAt;
    DateTime updatedAt;

    Datum({
        required this.id,
        required this.name,
        required this.position,
        required this.phone,
        required this.email,
        required this.address,
        required this.createdAt,
        required this.updatedAt,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        name: json["name"],
        position: json["position"],
        phone: json["phone"],
        email: json["email"],
        address: json["address"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "position": position,
        "phone": phone,
        "email": email,
        "address": address,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
    };
}
