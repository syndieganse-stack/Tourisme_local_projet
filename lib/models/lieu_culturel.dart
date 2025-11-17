// Fichier : lib/models/lieu_culturel.dart

class LieuCulturel {
  final String id; 
  final String nom;
  final String descriptionCourte;
  final String localisation; 
  final String historiqueDetaille; 
  final List<String> symbolesCles; 
  
  LieuCulturel({
    required this.id,
    required this.nom,
    required this.descriptionCourte,
    required this.localisation,
    required this.historiqueDetaille,
    required this.symbolesCles,
    // required this.mediaList,
  });
}