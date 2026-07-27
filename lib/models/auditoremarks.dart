class Remarks {
  final int remarksId;
  final String remarks;

  Remarks({
    required this.remarksId,
    required this.remarks,
  });

  // Factory method to create a Remarks object from JSON
  factory Remarks.fromJson(Map<String, dynamic> json) {
    return Remarks(
      remarksId: json['remarks_id'],
      remarks: json['remarks'],
    );
  }

  // Method to convert a Remarks object into JSON
  Map<String, dynamic> toJson() {
    return {
      'remarks_id': remarksId,
      'remarks': remarks,
    };
  }

  // Static method to parse a list of Remarks from JSON
  static List<Remarks> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => Remarks.fromJson(json)).toList();
  }
}
