import 'package:flutter/material.dart';
import 'package:practica6esther/models/simpson_response.dart';
import 'package:practica6esther/services/simpson_service.dart';

class SimpsonsProvider extends ChangeNotifier {
  final SimpsonsService _service = SimpsonsService();

  // Lista paginada
  final List<Result> characters = [];
  int _page = 1;
  bool loading = false;
  bool hasMore = true;

  // Detalle
  Result? selected;
  bool loadingDetail = false;
  String? errorDetail;

  SimpsonsProvider() {
    loadMore(); // carga la primera página (20 personajes)
  }

  Future<void> loadMore() async {
    if (loading || !hasMore) return;
    loading = true;
    notifyListeners();

    try {
      final welcome = await _service.getCharacters(_page);
      characters.addAll(welcome.results);
      _page++;
      if (welcome.next == null) hasMore = false; // última página
    } catch (e) {
      hasMore = false;
    }

    loading = false;
    notifyListeners();
  }

  Future<void> loadDetail(int id) async {
    loadingDetail = true;
    errorDetail = null;
    selected = null;
    notifyListeners();

    try {
      selected = await _service.getCharacter(id);
    } catch (e) {
      errorDetail = 'Error al cargar el personaje';
    }

    loadingDetail = false;
    notifyListeners();
  }
}