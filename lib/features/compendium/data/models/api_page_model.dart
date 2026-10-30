class ApiPageModel<T> {
  final int count;
  final String? next;
  final String? previous;
  final List<T> results;

  const ApiPageModel({
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
  });

  factory ApiPageModel.fromJson( Map<String, dynamic> json, T Function(Map<String, dynamic>) fromJsonT ) {
    
    return ApiPageModel<T>(
      count: json['count'] ?? 0,
      next: json['next'],
      previous: json['previous'],
      results: (json['results'] as List).map( (item) => fromJsonT(item) ).toList(),
    );
  }
}