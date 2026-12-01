import 'package:api_rest_1/models/post.dart';
import 'package:http/http.dart' as http;

class PostService {

  //hacemos la peticion al api para solicitar la Lista de Post
  Future<List<Post>?> obtenerPosts() async {
    //Creamos un cliente HTTP que nos va a permitit enviasr la peticion
    var client = http.Client();
    //convertimos la dirrecion en un objeto uri
    var uri = Uri.parse('https://jsonplaceholder.typicode.com/posts');
    //enviamos la peticion get y esperemos la respuesta del servidor
    var response = await client.get(uri);


    //El codigo 200indica qe la peticion se ha realizado correctamente
    if(response.statusCode ==200){
      var json = response.body;
      //decodificamos ese texto y transformamos cada elemento json en un objeto Post
      return postFromJson(json);
    }
    //si no es 200 no se devuelve ninguna lista(null)
    return null;
  }

}