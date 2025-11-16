import 'package:flutter/material.dart';
import 'video_player_screen.dart'; 

const List<Map<String, String>> mediaList = [
  // Images initiales
  {'type': 'image', 'path': 'assets/images/20250414_092740.jpg', 'title': 'Statue d\'entrée'},
  {'type': 'image', 'path': 'assets/images/20250414_092800.jpg', 'title': 'Détail de la place'},
  {'type': 'image', 'path': 'assets/images/20250414_092914.jpg', 'title': 'Lieu de culte'},
  {'type': 'image', 'path': 'assets/images/20250414_092828.jpg', 'title': 'Façade typique'},
  
  // Les 5 Vidéos fournies
  {'type': 'video', 'path': 'assets/videos/VID-20250328-WA0001.mp4', 'title': 'Cérémonie Vodoun 1'},
  {'type': 'video', 'path': 'assets/videos/VID-20250430-WA0010.mp4', 'title': 'Rites et Prières'},
  {'type': 'video', 'path': 'assets/videos/VID-20250914-WA0002.mp4', 'title': 'Histoires de la Place'},
  {'type': 'video', 'path': 'assets/videos/2025-11-01-102944415 (1).mp4', 'title': 'Ambiances à Dohami'},
  {'type': 'video', 'path': 'assets/videos/placeholder_video.mp4', 'title': 'Témoignages locaux'}, // Assurez-vous d'ajouter ce fichier
];


class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Galerie Multimédia'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, 
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.8,
        ),
        itemCount: mediaList.length,
        itemBuilder: (context, index) {
          final media = mediaList[index];
          return _MediaCard(
            media: media,
            onTap: () {
              if (media['type'] == 'video') {
                // Navigation vers le lecteur vidéo
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => VideoPlayerScreen(videoPath: media['path']!),
                  ),
                );
              } else {
                // Affichage de l'image en plein écran
                _showFullScreenImage(context, media);
              }
            },
          );
        },
      ),
    );
  }
  
  void _showFullScreenImage(BuildContext context, Map<String, String> media) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(title: Text(media['title']!)),
          body: Center(
            // Utilisation d'un Hero Widget pour une transition esthétique
            child: Hero(
              tag: media['path']!, 
              child: Image.asset(media['path']!, fit: BoxFit.contain),
            ),
          ),
        ),
      ),
    );
  }
}

// Widget pour une carte multimédia attrayante
class _MediaCard extends StatelessWidget {
  final Map<String, String> media;
  final VoidCallback onTap;

  const _MediaCard({required this.media, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Image pour la vignette
                    Hero( // Ajout du Hero Widget pour la transition
                      tag: media['path']!,
                      child: Image.asset(
                        media['path']!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => 
                            const Center(child: Icon(Icons.error_outline, size: 40, color: Colors.red)),
                      ),
                    ),
                    
                    // Icône de lecture pour les vidéos
                    if (media['type'] == 'video')
                      const Icon(
                        Icons.play_circle_fill,
                        color: Colors.white,
                        size: 50,
                      ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                media['title']!,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}