class ClassFeature {
  final String index;
  final String name;
  final String url;

  ClassFeature({
    required this.index,
    required this.name,
    required this.url,
  });

  factory ClassFeature.fromJson(
    Map<String, dynamic> json,
  ) {
    return ClassFeature(
      index: json['index'],
      name: json['name'],
      url: json['url'],
    );
  }
}