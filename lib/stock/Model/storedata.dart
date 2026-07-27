class StoreResponse {
  final List<StoreData> items;

  StoreResponse({required this.items});

  factory StoreResponse.fromJson(Map<String, dynamic> json) {
    return StoreResponse(
      items: (json['items'] as List)
          .map((item) => StoreData.fromJson(item))
          .toList(),
    );
  }
}

class StoreData {
  final String storeName;
  final String storeId;

  StoreData({
    required this.storeName,
    required this.storeId,
  });

  factory StoreData.fromJson(Map<String, dynamic> json) {
    return StoreData(
      storeName: json['store_name'] ?? '',
      storeId: json['store_id'].toString(),
    );
  }
}
