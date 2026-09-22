class SavingThrow {
  final String index;
  final String name;
  final String url;

  SavingThrow({
    required this.index,
    required this.name,
    required this.url,
  });

  factory SavingThrow.fromJson(
    Map<String, dynamic> json,
  ) {
    return SavingThrow(
      index: json['index'],
      name: json['name'],
      url: json['url'],
    );
  }
}