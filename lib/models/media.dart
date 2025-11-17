enum MediaType { image, video }

class Media {
  final MediaType type; 
  final String assetPath; 
  final String description; 
  
  Media({
    required this.type,
    required this.assetPath,
    required this.description,
  });
}