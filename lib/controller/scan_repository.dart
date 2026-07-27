import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../constants/endpoints.dart';
import '../models/scan_model.dart';

class AssetsRepository extends ChangeNotifier {
  bool isLoading = false;
  void setLoader(bool value) {
    isLoading = value;
    notifyListeners();
  }
  Future<List<AssignedAsset>> qrsearch({
    required String spId,
    int? offset,
    String? query,
  }) async {
    try {
      setLoader(true);

      final url = query != null
          ? 'http://portal.sabirsgroup.com:8184/ords/sabroso_ords/HR-ADMIN/assign-assets?offset=${offset ?? 0}&search_term=$query&sp_id=$spId'
          : 'http://portal.sabirsgroup.com:8184/ords/sabroso_ords/HR-ADMIN/assign-assets?offset=${offset ?? 0}&sp_id=$spId';

      final response = await ApiCalls.get(
        url: url,
        headers: {"Content-Type": "application/json"},
      );

      debugPrint('Assigned Assets: $response');

      if (response != null && response['items'] != null) {
        List<dynamic> dynamicItem = response['items'];
        final assignedAssets =
        dynamicItem.map((e) => AssignedAsset.fromJson(e)).toList();
        return assignedAssets;
      }
    } catch (e) {
      debugPrint('Exception in qrsearch: $e');
    } finally {
      setLoader(false);
    }
    return <AssignedAsset>[];
  }

  Future<List<AssignedAsset>> searchQrs({required String assetQr}) async {
    try {
      setLoader(true);

      final url = 'http://portal.sabirsgroup.com:8184/ords/sabroso_ords/HR-ADMIN/assign-assets?asset_qr=$assetQr';

      final response = await ApiCalls.get(
        url: url,
        headers: {"Content-Type": "application/json"},
      );

      debugPrint('Assets search: $response');

      if (response != null && response['items'] != null) {
        List<dynamic> dynamicItemList = response['items'];
        final assignedAssetsList =
        dynamicItemList.map((e) => AssignedAsset.fromJson(e)).toList();
        return assignedAssetsList;
      }
    } catch (e) {
      debugPrint('Exception in searchQrs: $e');
    } finally {
      setLoader(false);
    }
    return <AssignedAsset>[];
  }

  Future<void>  scanfreezer({
    required int customerId,
    String? customerName,
    String? createdBy,
    String? scanDate,
    List<Map<String, dynamic>>? details,
    String? assetQr,
    String? auditLat,
    String? auditLon,
    String? auditBy,
    String? remarks,
    String? image1,
    String? image2,
    String? image3,
    String? image4,
  }) async {
    try {
      setLoader(true);

      final freezerQrData = {
        "asset_qr": assetQr,
        "customer_id": customerId,
        "lat1": auditLat,
        "lon1": auditLon,
        "audit_by": auditBy,
        "audit_remarks":remarks,
        "image1": image1,
        "image2": image2,
        "image3": image3,
        "image4": image4
      };

      debugPrint("FREEZERQR Request Body: ${jsonEncode(freezerQrData)}");

      final freezerQrUrl = Uri.parse(
        'http://203.99.177.139:8080/ords/sabroso_ords/audit/FREEZERQR',
      );

      final freezerQrResponse = await http.post(
        freezerQrUrl,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(freezerQrData),
      );

      debugPrint("FREEZERQR Status: ${freezerQrResponse.statusCode}");
      debugPrint("FREEZERQR Response Body: ${freezerQrResponse.body}");

    } catch (e) {
      debugPrint('Exception: $e');
    } finally {
      setLoader(false);
    }
  }
  Future<void> scanAsset({
    required int customerId,
    String? customerName,
    String? createdBy,
    String? scanDate,
    List<Map<String, dynamic>>? details,
    String? assetQr,
    String? auditLat,
    String? auditLon,
    String? auditBy,
    String? remarks,
    String? image1,
    String? image2,
    String? image3,
    String? image4,
  }) async {
    try {
      setLoader(true);
      final auditAssetsData = {
        "asset_qr": assetQr,
        "customer_id": customerId,
        "lat1": auditLat,
        "lon1": auditLon,
        "audit_by": auditBy,
        "audit_remarks":remarks,
        "image1": image1,
        "image2": image2,
        "image3": image3,
        "image4": image4
      };

      debugPrint("AUDIT_ASSETS Request Body: ${jsonEncode(auditAssetsData)}");

      final auditAssetsResponse = await http.post(
        Uri.parse(
            'http://portal.sabirsgroup.com:8184/ords/sabroso_ords/NEW_MODULE/AUDIT_ASSETS'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(auditAssetsData),
      );

      debugPrint("AUDIT_ASSETS Status: ${auditAssetsResponse.statusCode}");
      debugPrint("AUDIT_ASSETS Response Body: ${auditAssetsResponse.body}");
    } catch (e) {
      debugPrint('Exception: $e');
    } finally {
      setLoader(false);
    }
  }



  Future<void> putAuditAsset({
    String?assetQr,
    String? remarks,
    String? auditFinding,
    String? auditBy,
    String? scanDate,
    int? customerid,
    dynamic? badconditions,
    String? lastverifeddate,
    //required List<String> images,
  }) async {
    try {
      setLoader(true);
      final String url =
          "http://portal.sabirsgroup.com:8184/ords/sabroso_ords/NEW_MODULE/AUDIT_ASSETS"
          "?ASSET_QR=$assetQr"
          "&REMARKS=${Uri.encodeComponent(remarks!)}"
          "&AUDIT_FINDING=$auditFinding"
          "&AUDIT_BY=$auditBy"
          "&SCANE_DATE=$scanDate"
          "&CUSTOMER_ID=$customerid"
          "&bad_condition=$badconditions"
          "&LAST_AUDIT_VERIFIED=$scanDate";
      debugPrint("POST AUDIT_ASSETS URL: $url");
      final response = await http.put(
        Uri.parse(url),
      );
      debugPrint("Status: ${response.statusCode}");
      debugPrint("Response: ${response.body}");
    } catch (e) {
      debugPrint("Exception: $e");
    } finally {
      setLoader(false);
    }
  }
}
