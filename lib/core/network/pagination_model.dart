class PaginatedResponse<T> {
  final List<T> items;
  final int page;
  final int pageSize;
  final int totalItems;
  final bool hasMore;

  const PaginatedResponse({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalItems,
    required this.hasMore,
  });

  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    final list = (json['items'] as List<dynamic>?)
            ?.map((e) => fromJsonT(e as Map<String, dynamic>))
            .toList() ??
        [];
    final page = json['page'] as int? ?? 1;
    final pageSize = json['page_size'] ?? json['pageSize'] ?? 20;
    final totalItems = json['total_items'] ?? json['totalItems'] ?? list.length;

    return PaginatedResponse<T>(
      items: list,
      page: page,
      pageSize: pageSize,
      totalItems: totalItems,
      hasMore: (page * pageSize) < totalItems,
    );
  }
}
