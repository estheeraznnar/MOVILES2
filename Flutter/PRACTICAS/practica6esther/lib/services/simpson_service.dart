import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:practica6esther/models/simpson_response.dart';

class SimpsonsService {
  static const String _baseUrl = 'https://thesimpsonsapi.com/api';

  // Lista: 20 personajes por página
  Future<Welcome> getCharacters(int page) async {
    final response =
        await http.get(Uri.parse('$_baseUrl/characters?page=$page'));

    if (response.statusCode == 200) {
      return welcomeFromJson(response.body);
    } else {
      throw Exception('Error al cargar personajes');
    }
  }

  // Detalle: un solo personaje
  Future<Result> getCharacter(int id) async {
    final response = await http.get(Uri.parse('$_baseUrl/characters/$id'));

    if (response.statusCode == 200) {
      return Result.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Error al cargar el personaje');
    }
  }
}