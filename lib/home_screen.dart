import 'package:flutter/material.dart';
import 'gallery_screen.dart'; 
import 'details_screen.dart'; 

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary; 

    return Scaffold(
      appBar: AppBar(
        title: const Text('Place Vodoun Sakpata Dohami'),
      ),
      body: ListView(
        children: <Widget>[
          
          Image.asset(
            
            'assets/images/20250414_092740.jpg', 
            fit: BoxFit.cover,
            height: 250,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Découvrez l\'âme de Porto-Novo',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 24),
                ),
                const SizedBox(height: 8),
                Text(
                  'La place Vodoun Sakpata Dohami est un lieu prépondérant de la tradition et de la culture à Porto-Novo, honorant le Vodoun de la Terre. Elle est le cœur vibrant des pratiques ancestrales.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 20),
                
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const DetailsScreen()),
                    );
                  },
                  icon: const Icon(Icons.info_outline, color: Colors.white),
                  label: const Text('En Savoir Plus sur Sakpata', style: TextStyle(color: Colors.white, fontSize: 16)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                
                // 4. Bouton "Voir la Galerie"
                Text(
                  'Images et Vidéos à Explorer',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: () {
                     Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const GalleryScreen()),
                    );
                  },
                  icon: Icon(Icons.photo_library, color: primaryColor),
                  label: Text('Explorer la Galerie', style: TextStyle(color: primaryColor)),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: primaryColor),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}