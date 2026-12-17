import 'dart:convert';

Welcome welcomeFromJson(String str) => Welcome.fromJson(json.decode(str));

String welcomeToJson(Welcome data) => json.encode(data.toJson());

class Welcome {
  int count;
  String? next;
  String? prev;
  int pages;
  List<Result> results;

  Welcome({
    required this.count,
    this.next,
    this.prev,
    required this.pages,
    required this.results,
  });

  factory Welcome.fromJson(Map<String, dynamic> json) => Welcome(
        count: json["count"] ?? 0,
        next: json["next"],
        prev: json["prev"],
        pages: json["pages"] ?? 0,
        results: List<Result>.from(
            (json["results"] ?? []).map((x) => Result.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "count": count,
        "next": next,
        "prev": prev,
        "pages": pages,
        "results": List<dynamic>.from(results.map((x) => x.toJson())),
      };
}

class Result {
  int id;
  String name;
  int? age;
  String? birthdate;
  String? gender;
  String? occupation;
  String portraitPath;
  List<String> phrases;
  String? status;

  Result({
    required this.id,
    required this.name,
    this.age,
    this.birthdate,
    this.gender,
    this.occupation,
    required this.portraitPath,
    required this.phrases,
    this.status,
  });

  // URL completa de la imagen
  String get imageUrl => "https://cdn.thesimpsonsapi.com/500$portraitPath";

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        id: json["id"],
        name: json["name"] ?? "",
        age: json["age"],
        birthdate: json["birthdate"],
        gender: json["gender"],
        occupation: json["occupation"],
        portraitPath: json["portrait_path"] ?? "",
        phrases: List<String>.from((json["phrases"] ?? []).map((x) => x)),
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "age": age,
        "birthdate": birthdate,
        "gender": gender,
        "occupation": occupation,
        "portrait_path": portraitPath,
        "phrases": List<dynamic>.from(phrases.map((x) => x)),
        "status": status,
      };
}