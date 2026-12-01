import 'package:appi_rest_2/provider/rickmorty_provider.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
   
  const HomeScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Rick & Morty'),
        centerTitle: true,),
      body: FutureBuilder(
        future: RickMortyProvider().obtenerPersonajes(), 
        builder: (context, snapshot) {
          if ( snapshot.hasError) {
            return Center(child: Text('Se ha producido un error'));
          }
          else if ( snapshot.connectionState == ConnectionState.waiting ) {
            return Center(child: CircularProgressIndicator.adaptive());
          } else {
            return Center(child: Text('Datos recibidos'));
          }
        },)
    );
  }
}