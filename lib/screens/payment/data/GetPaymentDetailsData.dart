/// id : 2
/// project : 2
/// date : "2024-06-28"
/// img : "/media/doc/cashinward_Wpqyza7.png"
/// receipt_number : "45"
/// payment_method : 2
/// payment_amount : "552515.00"

class GetPaymentDetailsData {
  GetPaymentDetailsData({
      num? id, 
      num? project, 
      String? date, 
      String? img, 
      String? receiptNumber, 
      num? paymentMethod, 
      String? paymentAmount,}){
    _id = id;
    _project = project;
    _date = date;
    _img = img;
    _receiptNumber = receiptNumber;
    _paymentMethod = paymentMethod;
    _paymentAmount = paymentAmount;
}

  GetPaymentDetailsData.fromJson(dynamic json) {
    _id = json['id'];
    _project = json['project'];
    _date = json['date'];
    _img = json['img'];
    _receiptNumber = json['receipt_number'];
    _paymentMethod = json['payment_method'];
    _paymentAmount = json['payment_amount'];
  }
  num? _id;
  num? _project;
  String? _date;
  String? _img;
  String? _receiptNumber;
  num? _paymentMethod;
  String? _paymentAmount;
GetPaymentDetailsData copyWith({  num? id,
  num? project,
  String? date,
  String? img,
  String? receiptNumber,
  num? paymentMethod,
  String? paymentAmount,
}) => GetPaymentDetailsData(  id: id ?? _id,
  project: project ?? _project,
  date: date ?? _date,
  img: img ?? _img,
  receiptNumber: receiptNumber ?? _receiptNumber,
  paymentMethod: paymentMethod ?? _paymentMethod,
  paymentAmount: paymentAmount ?? _paymentAmount,
);
  num? get id => _id;
  num? get project => _project;
  String? get date => _date;
  String? get img => _img;
  String? get receiptNumber => _receiptNumber;
  num? get paymentMethod => _paymentMethod;
  String? get paymentAmount => _paymentAmount;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['project'] = _project;
    map['date'] = _date;
    map['img'] = _img;
    map['receipt_number'] = _receiptNumber;
    map['payment_method'] = _paymentMethod;
    map['payment_amount'] = _paymentAmount;
    return map;
  }

}