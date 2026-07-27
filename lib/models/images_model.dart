class Imagesdata {
  String? retailId;
  String? frontSidePic;
  String? freezerOutPic;
  String? freezerInsidePic;
  String? priceListPic;
  String? barcodePic;
  String? optional1;
  String? optional2;
  String? optional3;
  String? optional4;
  String? optional5;
  String? optional6;
  String? optional7;
  String? Signature;

  Imagesdata(
      {this.retailId,
        this.frontSidePic,
        this.freezerOutPic,
        this.freezerInsidePic,
        this.priceListPic,
        this.barcodePic,
        this.optional1,
        this.optional2,
        this.optional3,
        this.optional4,
        this.optional5,
        this.optional6,
        this.optional7});

  Imagesdata.fromJson(Map<String, dynamic> json) {
    retailId = json['idd'];
    frontSidePic = json['front_side_pic'];
    freezerOutPic = json['freezer_out_pic'];
    freezerInsidePic = json['freezer_inside_pic'];
    priceListPic = json['price_list_pic'];
    barcodePic = json['barcode_pic'];
    optional1 = json['optional_1'];
    optional2 = json['optional_2'];
    optional3 = json['optional_3'];
    optional4 = json['optional_4'];
    optional5 = json['optional_5'];
    optional6 = json['optional_6'];
    optional7 = json['optional_7'];
    Signature = json['signature'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['idd'] = retailId;
    data['front_side_pic'] = frontSidePic;
    data['freezer_out_pic'] = freezerOutPic;
    data['freezer_inside_pic'] = freezerInsidePic;
    data['price_list_pic'] = priceListPic;
    data['barcode_pic'] = barcodePic;
    data['optional_1'] = optional1;
    data['optional_2'] = optional2;
    data['optional_3'] = optional3;
    data['optional_4'] = optional4;
    data['optional_5'] = optional5;
    data['optional_6'] = optional6;
    data['optional_7'] = optional7;
    data['signature'] = Signature;
    return data;
  }
}
// class Imagesdatadbms {
//   String? retailId;
//   String? frontSidePic;
//   String? freezerOutPic;
//   String? freezerInsidePic;
//   String? priceListPic;
//   String? barcodePic;
//   String? optional1;
//   String? optional2;
//   String? optional3;
//   String? optional4;
//   String? optional5;
//   String? optional6;
//   String? optional7;
//
//   Imagesdatadbms(
//       {this.retailId,
//         this.frontSidePic,
//         this.freezerOutPic,
//         this.freezerInsidePic,
//         this.priceListPic,
//         this.barcodePic,
//         this.optional1,
//         this.optional2,
//         this.optional3,
//         this.optional4,
//         this.optional5,
//         this.optional6,
//         this.optional7});
//
//   Imagesdatadbms.fromJson(Map<String, dynamic> json) {
//     retailId = json['retail_id'];
//     frontSidePic = json['front_side_pic'];
//     freezerOutPic = json['freezer_out_pic'];
//     freezerInsidePic = json['freezer_inside_pic'];
//     priceListPic = json['price_list_pic'];
//     barcodePic = json['barcode_pic'];
//     optional1 = json['optional_1'];
//     optional2 = json['optional_2'];
//     optional3 = json['optional_3'];
//     optional4 = json['optional_4'];
//     optional5 = json['optional_5'];
//     optional6 = json['optional_6'];
//     optional7 = json['optional_7'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['retail_id'] = retailId;
//     data['front_side_pic'] = frontSidePic;
//     data['freezer_out_pic'] = freezerOutPic;
//     data['freezer_inside_pic'] = freezerInsidePic;
//     data['price_list_pic'] = priceListPic;
//     data['barcode_pic'] = barcodePic;
//     data['optional_1'] = optional1;
//     data['optional_2'] = optional2;
//     data['optional_3'] = optional3;
//     data['optional_4'] = optional4;
//     data['optional_5'] = optional5;
//     data['optional_6'] = optional6;
//     data['optional_7'] = optional7;
//     return data;
//   }
// }
class AvailabilityImages {
  int? closeId;
  String? image1;
  String? image2;
  String? image3;
  String? image4;
  String? image5;
  String? image6;

  AvailabilityImages(
      {this.closeId,
        this.image1,
        this.image2,
        this.image3,
        this.image4,
        this.image5,
        this.image6});

  AvailabilityImages.fromJson(Map<String, dynamic> json) {
    closeId = json['close_id'];
    image1 = json['image_1'];
    image2 = json['image_2'];
    image3 = json['image_3'];
    image4 = json['image_4'];
    image5 = json['image_5'];
    image6 = json['image_6'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['close_id'] = this.closeId;
    data['image_1'] = this.image1;
    data['image_2'] = this.image2;
    data['image_3'] = this.image3;
    data['image_4'] = this.image4;
    data['image_5'] = this.image5;
    data['image_6'] = this.image6;
    return data;
  }
}



class StockImages {
  int? stockId;
  String? image1;
  String? image2;
  String? image3;
  String? image4;
  String? image5;
  String? image6;

  StockImages(
      {this.stockId,
        this.image1,
        this.image2,
        this.image3,
        this.image4,
        this.image5,
        this.image6});

  StockImages.fromJson(Map<String, dynamic> json) {
    stockId = json['stock_mast_id'];
    image1 = json['image_1'];
    image2 = json['image_2'];
    image3 = json['image_3'];
    image4 = json['image_4'];
    image5 = json['image_5'];
    image6 = json['image_6'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['stock_mast_id'] = this.stockId;
    data['image_1'] = this.image1;
    data['image_2'] = this.image2;
    data['image_3'] = this.image3;
    data['image_4'] = this.image4;
    data['image_5'] = this.image5;
    data['image_6'] = this.image6;
    return data;
  }
}