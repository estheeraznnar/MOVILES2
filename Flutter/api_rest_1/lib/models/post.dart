import 'dart:convert';

List<Post> postFromJson(String str) =>
    List<Post>.from(json.decode(str).map((x) => Post.fromJson(x)));

String postToJson(List<Post> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

//Esthe archivo contiene el modelo de datos post
//y las funciones para convertir el json de la api
//y objetos de dart
class Post {
  int userId;
  int id;
  String title;
  String? body; //el interrogatorio es que puede ser nulo

  Post({
    required this.userId,
    required this.id,
    required this.title,
    this.body,
  });

  //Constructor de fabrica: crea un Post leyendo los campos del Json
  factory Post.fromJson(Map<String, dynamic> json) => Post(
    userId: json["userId"],
    id: json["id"],
    title: json["title"],
    body: json["body"],
  );

  //devuelve in mapa con las propiedades del objeto, listo para modificar el JSON
  Map<String, dynamic> toJson() => {
    "userId": userId,
    "id": id,
    "title": title,
    "body": body,
  };
}
