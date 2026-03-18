class Song {
  final String fileName; // nombre completo del archivo
  final String artist; // autor
  final String title; // título

  Song({required this.fileName, required this.artist, required this.title});

  factory Song.fromJson(Map<String, dynamic> json) {
    return Song(
      fileName: json["filepath"].split("/").last,
      artist: json["author"],
      title: json["title"],
    );
  }

  // getter
  String get assetPath => "assets/musica/$fileName";
}
