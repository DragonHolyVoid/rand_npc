class RaceTrait {
  final String index;
  final String name;
  final String url;

  RaceTrait({
    required this.index,
    required this.name,
    required this.url,
  });

  factory RaceTrait.fromJson(
    Map<String, dynamic> json,
  ) {
    return RaceTrait(
      index: json['index'],
      name: json['name'],
      url: json['url'],
    );
  }
}