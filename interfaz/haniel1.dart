import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

Future<List<Ruta>> buscaruta() async {
  final direccion = Uri.parse("https://jsonplaceholder.typicode.com/comments");
  final respuesta = await http.get(direccion);
  return compute(pasarInfo, respuesta.body);
}

List<Ruta> pasarInfo(String respuesta) {
  final pasar = json.decode(respuesta).cast<Map<String, dynamic>>();
  return pasar.map<Ruta>((json) => Ruta.fromJson(json)).toList();
}

class Ruta {
  final int id;
  final String name;
  final String email;
  final String body;

  Ruta({
    required this.id,
    required this.name,
    required this.email,
    required this.body,
  });

  factory Ruta.fromJson(Map<String, dynamic> json) {
    return Ruta(
      id: json["id"],
      name: json["name"],
      email: json["email"],
      body: json["body"],
    );
  }
}
