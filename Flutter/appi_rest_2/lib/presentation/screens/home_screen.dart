import 'package:appi_rest_2/provider/rickmorty_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final scrollController = ScrollController();

  int pagina = 1;
  bool isLoading = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    final rickAndMortyProvider = Provider.of<RickMortyProvider>(
      context,
      listen: false,
    );
    rickAndMortyProvider.obtenerPersonajes(pagina);
    scrollController.addListener(() async {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        setState(() {
          isLoading = true;
        });
        pagina++;
        await rickAndMortyProvider.obtenerPersonajes(pagina);
        setState(() {
          isLoading = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final rickAndMortyProvider = Provider.of<RickMortyProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Rick & Morty'), centerTitle: true),
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: rickAndMortyProvider.personajes.isNotEmpty
            ? ListaPersonajes(
                controller: scrollController,
                rickMortyProvider: rickAndMortyProvider,
                isLoading: isLoading,
              )
            : Center(child: CircularProgressIndicator.adaptive()),
      ),
    );
  }
}

class ListaPersonajes extends StatelessWidget {
  const new({
    super.key,
    required this._controller,
    required this.rickMortyProvider,
    required this.isLoading,
  });

  final RickMortyProvider rickMortyProvider;
  final bool isLoading;
  final ScrollController _controller;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      itemCount: isLoading
          ? rickMortyProvider.personajes.length + 2
          : rickMortyProvider.personajes.length,
      controller: _controller,
      itemBuilder: (context, index) {
        if (index < rickMortyProvider.personajes.length) {
          final personaje = rickMortyProvider.personajes[index];
          return GestureDetector(
            onTap: () {
              context.go('detalle', extra: personaje);
            },
            child: Card(
              child: Column(
                children: [
                  Expanded(
                    child: Image.network(
                      personaje.image ?? 'assets/portal.gif',
                      fit: .cover,
                    ),
                  ),
                  Text(
                    personaje.name!,
                    style: TextStyle(fontSize: 16, overflow: .ellipsis),
                  ),
                ],
              ),
            ),
          );
        } else {
          return Center(child: CircularProgressIndicator.adaptive());
        }
      },
    );
  }
}
