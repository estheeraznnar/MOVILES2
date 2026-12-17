import 'package:flutter/material.dart';
import 'package:practica6esther/providers/simpson_provider.dart';
import 'package:provider/provider.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SimpsonsProvider>();
    final c = provider.selected;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow,
        title: const Text('Detalle'),
      ),
      body: provider.loadingDetail
          ? const Center(child: CircularProgressIndicator())
          : (provider.errorDetail != null || c == null)
              ? Center(child: Text(provider.errorDetail ?? 'Sin datos'))
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        color: Colors.yellow,
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Image.network(
                              c.imageUrl,
                              height: 250,
                              errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.person, size: 120),
                            ),
                            const SizedBox(height: 12),
                            Text(c.name,
                                style: const TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            _infoTile(Icons.cake, 'Edad', c.age?.toString()),
                            _infoTile(Icons.calendar_month, 'Nacimiento',
                                c.birthdate),
                            _infoTile(Icons.wc, 'Género', c.gender),
                            _infoTile(Icons.work, 'Ocupación', c.occupation),
                            _infoTile(Icons.favorite, 'Estado', c.status),
                            const SizedBox(height: 16),
                            if (c.phrases.isNotEmpty) ...[
                              const Align(
                                alignment: Alignment.centerLeft,
                                child: Text('Frases',
                                    style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold)),
                              ),
                              const SizedBox(height: 8),
                              ...c.phrases.map((p) => Card(
                                    color: Colors.yellow.shade100,
                                    child: ListTile(
                                      leading: const Icon(Icons.format_quote),
                                      title: Text(p),
                                    ),
                                  )),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }

  Widget _infoTile(IconData icon, String label, String? value) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.orange),
        title: Text(label),
        subtitle: Text(value ?? 'Desconocido'),
      ),
    );
  }
}