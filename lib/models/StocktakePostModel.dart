class StockTakePostModel {
  int? masterOperation;
  String? branchId;
  String? sTOREID;
  String? cREATEDBY;
  String? uPDATEDBY;
  String? cASHDIFFER;
  String? cASHINHAND;
  String? iMPREST;
  String? Stoke_id;


  List<Items>? items;

  StockTakePostModel(
      {this.masterOperation,
        this.branchId,
        this.sTOREID,
        this.cREATEDBY,
        this.uPDATEDBY,
        this.cASHDIFFER,
        this.cASHINHAND,
        this.iMPREST,
        this.Stoke_id,
        this.items,

      });

  StockTakePostModel.fromJson(Map<String, dynamic> json) {
    masterOperation = json['master_operation'];
    branchId = json['branch_id'];
    sTOREID = json['STORE_ID'];
    cREATEDBY = json['CREATED_BY'];
    uPDATEDBY = json['UPDATED_BY'];
    cASHDIFFER = json['CASH_DIFFER'];
    cASHINHAND = json['CASH_IN_HAND'];
    iMPREST = json['IMPREST'];
    Stoke_id = json['Stoke_id'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data['master_operation'] = this.masterOperation;
    data['branch_id'] = this.branchId;
    data['STORE_ID'] = this.sTOREID;
    data['CREATED_BY'] = this.cREATEDBY;
    data['UPDATED_BY'] = this.uPDATEDBY;
    data['CASH_DIFFER'] = this.cASHDIFFER;
    data['CASH_IN_HAND'] = this.cASHINHAND;
    data['IMPREST'] = this.iMPREST;
    data['Stoke_id'] = this.Stoke_id;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }

    data.removeWhere((key, value) => value == null);
    return data;
  }
}

class Items {
  int? Stock_id;
  String? oPERATION;
  int? sTOCKDETAILID;
  int? iTEMID;
  int? pHYSICALQTY;
  int? sALE;
  int? rETURNQTY;
  int? eXPIREQTY;
  int? dAMAGEQTY;
  int? tOTAL;
  int? cLOSINGBALANCE;
  int? tOTALSTOCK;
  int? dIFFERENCESTOCK;
  String? uOM;
  String? iTEMDESC;
  String? Customer_name;
  String? Imprest;
  String? Difference;
  String? Cash_balance;
  int? Customer_id;
  double? weightinKgs;
  int? CashSale_id;


  Items(
      {
        this.Stock_id,
        this.oPERATION,
        this.sTOCKDETAILID,
        this.iTEMID,
        this.pHYSICALQTY,
        this.sALE,
        this.rETURNQTY,
        this.eXPIREQTY,
        this.dAMAGEQTY,
        this.tOTAL,
        this.cLOSINGBALANCE,
        this.tOTALSTOCK,
        this.dIFFERENCESTOCK,
        this.uOM,
        this.iTEMDESC,
        this.Imprest,
        this.Cash_balance,
        this.Customer_name,
        this.Difference,
        this.Customer_id,
        this.weightinKgs,
        this.CashSale_id
      });

  Items.fromJson(Map<String, dynamic> json) {
    Stock_id = json['stock_id'];
    oPERATION = json['OPERATION'];
    sTOCKDETAILID = json['STOCK_DETAIL_ID'];
    iTEMID = json['ITEM_ID'];
    pHYSICALQTY = json['PHYSICAL_QTY'];
    sALE = json['SALE'];
    rETURNQTY = json['RETURN_QTY'];
    eXPIREQTY = json['EXPIRE_QTY'];
    dAMAGEQTY = json['DAMAGE_QTY'];
    tOTAL = json['TOTAL'];
    cLOSINGBALANCE = json['CLOSING_BALANCE'];
    tOTALSTOCK = json['TOTAL_STOCK'];
    dIFFERENCESTOCK = json['DIFFERENCE_STOCK'];
    uOM = json['UOM'];
    iTEMDESC = json['ITEM_DESC'];
    Imprest = json['imprest'];
    Difference = json['difference'];
    Cash_balance = json['cash_balance'];
    Customer_name = json['customer_name'];
    Customer_id = json['customer_id'];
    weightinKgs = json['weight_in_kg'];
    CashSale_id = json['cash_sale_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data['stock_id'] = this.Stock_id;
    data['OPERATION'] = this.oPERATION;
    data['STOCK_DETAIL_ID'] = this.sTOCKDETAILID;
    data['ITEM_ID'] = this.iTEMID;
    data['PHYSICAL_QTY'] = this.pHYSICALQTY;
    data['SALE'] = this.sALE;
    data['RETURN_QTY'] = this.rETURNQTY;
    data['EXPIRE_QTY'] = this.eXPIREQTY;
    data['DAMAGE_QTY'] = this.dAMAGEQTY;
    data['TOTAL'] = this.tOTAL;
    data['CLOSING_BALANCE'] = this.cLOSINGBALANCE;
    data['TOTAL_STOCK'] = this.tOTALSTOCK;
    data['DIFFERENCE_STOCK'] = this.dIFFERENCESTOCK;
    data['UOM'] = this.uOM;
    data['ITEM_DESC'] = this.iTEMDESC;
    data['imprest'] = this.Imprest;
    data['difference'] = this.Difference;
    data['cash_balance'] = this.Cash_balance;
    data['customer_name'] = this.Customer_name;
    data['customer_id'] = this.Customer_id;
    data['weight_in_kg'] = this.weightinKgs;
    data['cash_sale_id'] = this.CashSale_id;
    data.removeWhere((key, value) => value == null);
    return data;
  }
}


