class CustomerStatusResponse {
  final int? resStatus;
  final String? resMessage;
  final List<CustomerStatus> items;

  CustomerStatusResponse({
    this.resStatus,
    this.resMessage,
    required this.items,
  });

  factory CustomerStatusResponse.fromJson(Map<String, dynamic> json) {
    return CustomerStatusResponse(
      resStatus: json['res_status'] is int
          ? json['res_status']
          : int.tryParse(json['res_status']?.toString() ?? ''),
      resMessage: json['res_message']?.toString(),
      items: (json['items'] as List? ?? [])
          .map((item) => CustomerStatus.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'res_status': resStatus,
      'res_message': resMessage,
      'items': items.map((item) => item.toJson()).toList(),
    };
  }
}

class CustomerStatus {
  final int? resStatus;
  final String? resMessage;
  final int? statusId;
  final String? statusType;
  final String? displayValue;
  final String? returnValue;

  CustomerStatus({
    this.resStatus,
    this.resMessage,
    this.statusId,
    this.statusType,
    this.displayValue,
    this.returnValue,
  });

  factory CustomerStatus.fromJson(Map<String, dynamic> json) {
    return CustomerStatus(
      resStatus: json['res_status'] is int
          ? json['res_status']
          : int.tryParse(json['res_status']?.toString() ?? ''),
      resMessage: json['res_message']?.toString(),
      statusId: json['status_id'] is int
          ? json['status_id']
          : int.tryParse(json['status_id']?.toString() ?? ''),
      statusType: json['status_type']?.toString(),
      displayValue: json['display_value']?.toString(),
      returnValue: json['return_value']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'res_status': resStatus,
      'res_message': resMessage,
      'status_id': statusId,
      'status_type': statusType,
      'display_value': displayValue,
      'return_value': returnValue,
    };
  }
}
