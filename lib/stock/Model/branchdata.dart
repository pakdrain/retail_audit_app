
class BranchResponse {
  final List<Branch>? items;

  BranchResponse({this.items});

  factory BranchResponse.fromJson(Map<String, dynamic> json) {
    return BranchResponse(
      items: (json['items'] as List<dynamic>?)
          ?.map((item) => Branch.fromJson(item))
          .toList(),
    );
  }
}

class Branch {
  final String? branchName;
  final String? branchNo;

  Branch({this.branchName, this.branchNo});

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      branchName: json['branch_name'] as String?,
      branchNo: json['branch_no'] as String?,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'branch_name': branchName,
      'branch_no': branchNo,
    };
  }
}
