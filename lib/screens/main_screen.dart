import '../providers/video_provider.dart' show VideoProvider;
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'newflix_player.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<VideoProvider>(context);

    if (provider.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('NewFlix'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.list), text: 'Videos'),
            Tab(icon: Icon(Icons.play_circle_fill), text: 'Reproductor'),
            Tab(icon: Icon(Icons.photo_library), text: 'Galería'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildVideoList(context, provider),
          _buildVideoPlayer(context, provider),
          _buildGallery(context, provider),
        ],
      ),
    );
  }

  Widget _buildVideoPlayer(BuildContext context, VideoProvider provider) {
    // Si no se ha seleccionado ningún video, se muestra un mensaje indicando que se debe seleccionar un video de la lista.
    if (provider.selectedVideo == null) {
      return const Center(child: Text('Selecciona un video para reproducir'));
    }
    // Si se ha seleccionado un video, se muestra el reproductor de video utilizando el widget NewFlixPlayer,
    // pasando el video seleccionado como parámetro.
    // NewFlixPlayer es un widget personalizado que se encarga de reproducir el video utilizando los paquetes
    // video_player y chewie, proporcionando una experiencia de reproducción más completa.
    return NewFlixPlayer(video: provider.selectedVideo!);
  }

  Widget _buildVideoList(BuildContext context, VideoProvider provider) {
    // ListView.builder se utiliza para construir una lista de videos de manera eficiente,
    // ya que solo construye los elementos que están visibles en la pantalla.
    return ListView.builder(
      // provider.videos.length se utiliza para determinar la cantidad de elementos en la lista,
      // provider.videos es la lista de videos que se ha cargado en el VideoProvider.
      // provider es el objeto que se obtiene del VideoProvider, y se utiliza para acceder a la lista de videos y al video seleccionado.
      // Provider.of<VideoProvider>(context) se utiliza para obtener el VideoProvider desde el contexto, lo que permite acceder a su estado y métodos.
      itemCount: provider.videos.length,
      itemBuilder: (context, index) {
        final video = provider.videos[index];

        // ListTile es un widget que representa un elemento de la lista, con un icono, un título y una descripción.
        // sus parámetros leading, title, subtitle y onTap se utilizan para mostrar la información del video y manejar la interacción del usuario.
        // leading muestra una imagen o un icono a la izquierda del título, en este caso, se muestra la primera imagen de la galería del video o un icono si no hay imágenes.
        // title muestra el título del video, y subtitle muestra una descripción breve del video.
        // onTap se utiliza para manejar el evento de tocar el elemento de la lista, en este caso, se selecciona el video y se cambia a la pestaña del reproductor.
        return ListTile(
          // video es el objeto de video actual en la lista, y se utiliza para mostrar su información en la interfaz de usuario.
          leading: video.gallery.isNotEmpty
              ? Image.asset(
                  video.gallery.first,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.video_library),
                )
              : const Icon(Icons.video_library),
          title: Text(video.title),
          subtitle: Text(video.description, maxLines: 1, overflow: TextOverflow.ellipsis),
          onTap: () {
            provider.selectVideo(video);
            _tabController.animateTo(1);
          },
        );
      },
    );
  }

  Widget _buildGallery(BuildContext context, VideoProvider provider) {
    if (provider.selectedVideo == null) {
      return const Center(child: Text("Selecciona un video de la lista"));
    }

    final gallery = provider.selectedVideo!.gallery;

    return GridView.builder(
      padding: const EdgeInsets.all(8.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 1,
      ),
      itemCount: gallery.length,
      itemBuilder: (context, index) {
        return Image.asset(
          gallery[index],
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) =>
              Container(color: Colors.grey[300], child: const Icon(Icons.broken_image)),
        );
      },
    );
  }
}
