# practica04_esther

Proyecto web para Flutter 3.47.9. No incluye Android/iOS, APK ni el SDK.
No ha sido compilado ni probado en este entorno.

1. Abre esta carpeta en VS Code.
2. Comprueba con `flutter --version` que utilizas 3.47.9.
3. Ejecuta `flutter pub get`.
4. Pulsa F5 o ejecuta `flutter run -d chrome`.

Requiere Flutter, Chrome y las extensiones Flutter/Dart instaladas.
.fvmrc indica la versión para FVM; no instala ni cambia el SDK automáticamente.

Para añadir Android con el SDK local:
`flutter create --platforms=android --project-name practica04_esther .`

LoginPage envía email y contraseña a HomePage con su constructor.
Navigator.pop vuelve al login. Usa datos ficticios; no hay autenticación real.
No se ha contrastado con el vídeo ni el repositorio del profesor.
