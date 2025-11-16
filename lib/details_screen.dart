import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  // Texte historique complet
  final String historyText = """
Bonjour mesdames et messieurs.
Soyez les bienvenu.e.s sur la place vodun Sakpata Dohami.

Cette place a été rénovée en 2020 par l'association OUADADA-BENIN, dans le cadre du projet « éclosions urbaines ». Ce travail a été réalisé avec la participation des communautés, des artisans du quartier et des artistes locaux.
Le but du projet << éclosions urbaines >> est de rénover progressivement le réseau des quarante (40) places vodun qui structurent le noyau ancien de la ville de Porto-Novo. L'action est soutenue par la Mairie de Porto-Novo ainsi que ses partenaires de longue date: la Communauté d'Agglomération de Cergy-Pontoise et la Métropole de Lyon, mais également par l'Agence Française de Développement (AFD), le Ministère de l'Europe et des Affaires Etrangères de France (MEAE) ou encore l'Union Européenne.   

Le vodun est souvent assimilé à de nombreux clichés : il évoque pour beaucoup la sorcellerie, la magie noire-certains pensent notamment aux poupées avec des clous-... bref, il est souvent associé, pour beaucoup, à des pratiques sataniques et démoniaques. C'est en fait la méconnaissance de ce patrimoine immatériel (cultuel, culturel et artistique), qui amène les gens à cultiver ce genre d'idées sur le voduùn, Grâce à cette visite, vous allez comprendre qu'en réalité, le vodun est d'abord un patrimoine. Elle vous permettra de mieux le comprendre, et de le démystifier. 

Le mot vodun est commun aux peuples de l'aire culturelle Adja-Tado. Adja-Tado est le nom d'un ancien royaume, situé dans l'actuel Togo. Le vodùn tire sa source des Orisha du peuple Yoruba (dans l'actuel Nigeria),
Le vodùn est une religion, mais plus largement, c'est une culture et un mode de vie. C'est une entité immatérielle qui surpasse l'homme, une force, une énergie qui peut emprunter plusieurs canaux pour s'exprimer. Le vodùn est un lien étroit qui unit les humains à leurs ancêtres et aux forces de la nature.

On distingue principalement deux catégories de vodùn : les vodùn liés aux forces de la nature (eau, air, feu et terre) et les ancêtres-dieux ou hinnùvodùn, qui sont des vodùn des lignages (c'est-à-dire, qui appartiennent à l'ensemble des personnes descendant de cet ancêtre). Ces vodùn sont installés dans des temples et des couvents qui sont construits sur des places vodùn appelées vodùn honto.

Ces places appartiennent à des lignages encore appelés collectivités familiales. La pratique du culte, les rites initiatiques et les cérémonies vodùn organisées par les lignages sur les places, sont des occasions exceptionnelles de transmission de l'histoire de ces lignages et de la mémoire collective entre les générations. Cela permet aussi de fédérer des individus qui, au quotidien, sont dispersés dans les différentes localités du Bénin et dans les pays voisins.

Les cérémonies rassemblent tous les membres du lignage, qu'ils soient au Bénin, au Togo, au Nigéria, etc. Elles ont lieu une fois par an, une fois tous les deux ans, voire une fois tous les trois ou cinq ans. Cela dépend de chaque lignage. En gùn, qui est l'une des deux principales langues parlées ici à Porto-Novo, avec le yoruba, on appelle le lignage Hinnùn.

Au cours de cette cérémonie appelée Hùnwê, les adeptes sortent du couvent en portant leur vodùn sur les épaules, sur la tête, au dos, dans les mains, etc. Ils se dirigent vers les arbres sacrés et les différents vodùn qui sont sur la place pour prier et faire des rituels. Ils viennent ensuite au centre de la place pour danser durant des heures, offrant ainsi un spectacle époustouflant au public, venu en nombre pour découvrir un patrimoine rarement accessible.
La place vodùn devient ainsi un lieu de spectacle.
  """;

  // --- Fonction pour afficher l'histoire (ajoutée) ---
  void _showHistory(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.9,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (_, scrollController) {
            return Container(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Ligne de tirage pour glisser
                  Container(
                    width: 40,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    margin: const EdgeInsets.only(bottom: 10),
                  ),
                  Text(
                    'Histoire et Démystification du Vodun',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const Divider(),
                  Expanded(
                    child: SingleChildScrollView(
                      controller: scrollController,
                      child: Text(
                        historyText,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              height: 1.6, // Améliore la lisibilité du bloc de texte
                            ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Fermer'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // --- Widgets de construction pour l'esthétique ---
  Widget _buildSectionTitle(BuildContext context, String title, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          color: color,
          fontSize: 22,
        ),
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, {required IconData icon, required String text}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary, size: 28),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRichTextPoint(BuildContext context, {required String title, required String content}) {
     return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(right: 8.0, top: 4),
            child: Icon(Icons.check_circle_outline, size: 18, color: Color(0xFF795548)),
          ),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: Theme.of(context).textTheme.bodyMedium,
                children: <TextSpan>[
                  TextSpan(
                    text: '$title ',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  TextSpan(text: content),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSymbolChip(BuildContext context, String label, IconData icon) {
    return Chip(
      avatar: Icon(icon, color: Colors.white, size: 18),
      label: Text(label, style: const TextStyle(color: Colors.white)),
      backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.8),
      elevation: 2,
    );
  }

  Widget _buildLocationInfo(BuildContext context, String title, String content, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).colorScheme.primary, size: 30),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(content),
        contentPadding: EdgeInsets.zero,
      ),
    );
  }
  // --- Fin des Widgets de construction ---


  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Histoire de Sakpata Dohami'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // --- Section 1: Introduction et Divinité ---
            _buildSectionTitle(context, 'Vodoun Sakpata : Le Maître de la Terre', primaryColor),
            
            _buildInfoCard(
              context,
              icon: Icons.public,
              text: "La place Vodoun Sakpata Dohami est dédiée à la divinité Sakpata, le Vodoun de la Terre, garant de la santé et du bien-être. Ce lieu est une ancre spirituelle pour la communauté, symbolisant la connexion profonde avec la nature et le monde invisible.",
            ),
            
            // --- NOUVELLE SECTION : Histoire (Ajoutée ici) ---
            const SizedBox(height: 20),
            _buildSectionTitle(context, 'Histoire et Culture Vodun', primaryColor),
            
            // Bouton qui ouvre la fenêtre modale avec l'histoire complète
            Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
              child: ElevatedButton.icon(
                onPressed: () => _showHistory(context), // Appel de la fonction
                icon: const Icon(Icons.menu_book),
                label: const Text(
                  'Découvrir l\'Histoire du Vodun (En savoir plus)',
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50), // Bouton pleine largeur
                ),
              ),
            ),
            
            // --- Section 2: Contexte Historique et Culturel (Déplacée et adaptée) ---
            // Vous pouvez laisser ces points pour un résumé rapide, ou les supprimer si l'histoire détaillée suffit.
            _buildRichTextPoint(
              context, 
              title: "Fondation:", 
              content: "Établie il y a plusieurs générations, la place Dohami est le théâtre de rites ancestraux. Elle a joué un rôle historique crucial dans la préservation des traditions face à l'évolution de la ville.",
            ),
            _buildRichTextPoint(
              context, 
              title: "Célébrations:", 
              content: "Chaque année, elle accueille de grandes cérémonies attirant des fidèles de tout le Bénin et de la diaspora, notamment lors des hommages au Vodoun, renforçant les liens communautaires.",
            ),
            
            // --- Section 3: Symboles Clés (Illustrés par vos photos) ---
            const SizedBox(height: 20),
            _buildSectionTitle(context, 'Symboles et Iconographie de la Place', primaryColor),
            
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _buildSymbolChip(context, 'La Hache (Force)', Icons.hardware),
                _buildSymbolChip(context, 'Les Cauris (Prospérité)', Icons.monetization_on),
                _buildSymbolChip(context, 'Le Serpent (Richesse)', Icons.pets),
                _buildSymbolChip(context, 'Les Piliers (Soutien)', Icons.architecture),
              ],
            ),
            
            const SizedBox(height: 15),
            _buildInfoCard(
              context,
              icon: Icons.palette,
              text: "Les motifs et couleurs (tons terreux, ocres) que l'on voit sur les bâtiments (comme sur la photo 'Bâtiment traditionnel') reflètent le lien direct avec la Terre, l'élément fondamental de Sakpata. Chaque statue et fresque raconte une partie de l'histoire locale.",
            ),

            // --- Section 4: Accès et Informations ---
            const SizedBox(height: 20),
            _buildSectionTitle(context, 'Informations Pratiques', primaryColor),

            _buildLocationInfo(context, 'Localisation', 'Quartier Dohami, près du centre historique de Porto-Novo.', Icons.location_on),
            _buildLocationInfo(context, 'Visite', 'Les visiteurs sont bienvenus dans le respect des lieux et des cérémonies en cours.', Icons.access_time),
          ],
        ),
      ),
    );
  }
}