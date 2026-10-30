class SourceReferenceModel {
  final String sourceSlug;
  final String sourceName;

  const SourceReferenceModel({
    required this.sourceSlug,
    required this.sourceName,
  });

  factory SourceReferenceModel.fromJson( Map<String, dynamic> json ) {
    return SourceReferenceModel(
      sourceSlug: json['document__slug'] ?? '',
      sourceName: json['document__title'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'document__slug': sourceSlug,
      'document__title': sourceName,
    };
  }
}