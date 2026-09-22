class Language {
  final String index;
  final String name;
  final String url;

  Language({
    required this.index,
    required this.name,
    required this.url,
  });

  factory Language.fromJson(
    Map<String, dynamic> json,
  ) {
    return Language(
      index: json['index'],
      name: json['name'],
      url: json['url'],
    );
  }
}