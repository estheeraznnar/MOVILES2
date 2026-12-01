import 'package:api_rest_1/models/post.dart';
import 'package:api_rest_1/services/post_service.dart';
import 'package:flutter/material.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  //Lista Post: la inicializo a null mientras no haya datos disponibles
  List<Post>? listaPosts;
  //Indicador para decir si esta cargando o ha terminado la carga
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
    //aqui inicio la carga de los post de la API
    obtenerPosts();
  }

  //Vamos a obtener las publicaciones
  void obtenerPosts() async {
    listaPosts = await PostService().obtenerPosts();
    //aqui solo marco la carga como completada si se recibio una respuesta valida
    if (listaPosts != null) {
      setState(() {
        isLoading = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Posts')),
      body: Visibility(
        visible: isLoading,
        replacement: Center(child: CircularProgressIndicator.adaptive()),
        child: ListView.builder(
          itemCount: listaPosts?.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      borderRadius: .circular(12),
                      color: Colors.lightBlueAccent,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          listaPosts![index].title,
                          maxLines: 2,
                          overflow: .ellipsis,
                          style: TextStyle(fontSize: 24, fontWeight: .bold),
                        ),
                        Text(
                          listaPosts![index].body ?? '',
                          maxLines: 3,
                          overflow: .ellipsis,
                          style: TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
