import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/cupertino.dart';
import '../../services/Apiresponse.dart';
class AuthRepository extends ChangeNotifier {
  bool isLoading = false;
  setLoading(bool v) {
    isLoading = v;
    notifyListeners();
  }
  final url2 = "http://portal.sabirsgroup.com:8184/ords/sabroso_ords/NEW_MODULE/INV_ITEMS";
  final url = "http://portal.sabirsgroup.com:8184/ords/sabroso_ords/NEW_MODULE/Branches?";
  final url1 = "http://portal.sabirsgroup.com:8184/ords/sabroso_ords/NEW_MODULE/store?branch_id";
  ///division
  ///
  //
    Future<List<DropDownValueModel>> fetchDivionData() async {
      List<DropDownValueModel> dropdownItems = [];
      final response = await ApiCalls.Diviondata(url: url2);
      if (response != null) {
        if (response.items != null) {
          dropdownItems = response.items!
              .map((branch) => DropDownValueModel(
            name: branch.valueSetDescription ?? 'Unknown',
            value: branch.valueSetValue ?? '0',
          ))
              .toList();
        } else {
          print("No branch data available.");
        }
      } else {
        print("Failed to retrieve branch data.");
      }

      return dropdownItems;
    }

  Future<List<DropDownValueModel>> fetchBranchData( String divisionId) async {
    List<DropDownValueModel> dropdownItems = [];

    final response = await ApiCalls.BranchData(url: url, divisionId: divisionId);

    if (response != null) {
      if (response.items != null) {
        dropdownItems = response.items!
            .map((branch) => DropDownValueModel(
          name: branch.branchName ?? 'Unknown',
          value: branch.branchNo ?? '0',
        ))
            .toList();
      } else {
        print("No branch data available.");
      }
    } else {
      print("Failed to retrieve branch data.");
    }

    return dropdownItems;
  }
  /////store
  Future<List<DropDownValueModel>> fetchStoreData(String branchid) async {
    List<DropDownValueModel> dropdownItems = [];
    final response = await ApiCalls.storeData(url: url1, branchid: branchid);
    if (response != null && response.items != null) {
      dropdownItems = response.items!
          .map((store) => DropDownValueModel(
        name: store.storeName ?? 'Unknown',
        value: store.storeId ?? '0',
      ))
          .toList();
    } else {
      print("Failed to retrieve store data.");
    }
    return dropdownItems;
  }
}
