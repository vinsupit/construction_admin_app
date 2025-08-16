/// id : 1
/// unit : "meter"
/// item : {"id":3,"item":"jally","price":"150.00","date":"2024-06-06","company":1,"unit":1}
/// get_total : "0.00"
/// name : "jally"
/// total_supplied_qty : "0.00"
/// qty : "0.00"
/// price : "33.00"
/// total_amount : "0.00"
/// taken_qty : "0.00"
/// date : "2024-06-06"
/// company : 1

class GetSiteStocksData {
  GetSiteStocksData({
      num? id, 
      String? unit, 
      Item? item, 
      String? getTotal, 
      String? name, 
      String? totalSuppliedQty, 
      String? qty, 
      String? price, 
      String? totalAmount, 
      String? takenQty, 
      String? date, 
      num? company,}){
    _id = id;
    _unit = unit;
    _item = item;
    _getTotal = getTotal;
    _name = name;
    _totalSuppliedQty = totalSuppliedQty;
    _qty = qty;
    _price = price;
    _totalAmount = totalAmount;
    _takenQty = takenQty;
    _date = date;
    _company = company;
}

  GetSiteStocksData.fromJson(dynamic json) {
    _id = json['id'];
    _unit = json['unit'];
    _item = json['item'] != null ? Item.fromJson(json['item']) : null;
    _getTotal = json['get_total'];
    _name = json['name'];
    _totalSuppliedQty = json['total_supplied_qty'];
    _qty = json['qty'];
    _price = json['price'];
    _totalAmount = json['total_amount'];
    _takenQty = json['taken_qty'];
    _date = json['date'];
    _company = json['company'];
  }
  num? _id;
  String? _unit;
  Item? _item;
  String? _getTotal;
  String? _name;
  String? _totalSuppliedQty;
  String? _qty;
  String? _price;
  String? _totalAmount;
  String? _takenQty;
  String? _date;
  num? _company;
GetSiteStocksData copyWith({  num? id,
  String? unit,
  Item? item,
  String? getTotal,
  String? name,
  String? totalSuppliedQty,
  String? qty,
  String? price,
  String? totalAmount,
  String? takenQty,
  String? date,
  num? company,
}) => GetSiteStocksData(  id: id ?? _id,
  unit: unit ?? _unit,
  item: item ?? _item,
  getTotal: getTotal ?? _getTotal,
  name: name ?? _name,
  totalSuppliedQty: totalSuppliedQty ?? _totalSuppliedQty,
  qty: qty ?? _qty,
  price: price ?? _price,
  totalAmount: totalAmount ?? _totalAmount,
  takenQty: takenQty ?? _takenQty,
  date: date ?? _date,
  company: company ?? _company,
);
  num? get id => _id;
  String? get unit => _unit;
  Item? get item => _item;
  String? get getTotal => _getTotal;
  String? get name => _name;
  String? get totalSuppliedQty => _totalSuppliedQty;
  String? get qty => _qty;
  String? get price => _price;
  String? get totalAmount => _totalAmount;
  String? get takenQty => _takenQty;
  String? get date => _date;
  num? get company => _company;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['unit'] = _unit;
    if (_item != null) {
      map['item'] = _item?.toJson();
    }
    map['get_total'] = _getTotal;
    map['name'] = _name;
    map['total_supplied_qty'] = _totalSuppliedQty;
    map['qty'] = _qty;
    map['price'] = _price;
    map['total_amount'] = _totalAmount;
    map['taken_qty'] = _takenQty;
    map['date'] = _date;
    map['company'] = _company;
    return map;
  }

}

/// id : 3
/// item : "jally"
/// price : "150.00"
/// date : "2024-06-06"
/// company : 1
/// unit : 1

class Item {
  Item({
      num? id, 
      String? item, 
      String? price, 
      String? date, 
      num? company, 
      num? unit,}){
    _id = id;
    _item = item;
    _price = price;
    _date = date;
    _company = company;
    _unit = unit;
}

  Item.fromJson(dynamic json) {
    _id = json['id'];
    _item = json['item'];
    _price = json['price'];
    _date = json['date'];
    _company = json['company'];
    _unit = json['unit'];
  }
  num? _id;
  String? _item;
  String? _price;
  String? _date;
  num? _company;
  num? _unit;
Item copyWith({  num? id,
  String? item,
  String? price,
  String? date,
  num? company,
  num? unit,
}) => Item(  id: id ?? _id,
  item: item ?? _item,
  price: price ?? _price,
  date: date ?? _date,
  company: company ?? _company,
  unit: unit ?? _unit,
);
  num? get id => _id;
  String? get item => _item;
  String? get price => _price;
  String? get date => _date;
  num? get company => _company;
  num? get unit => _unit;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['item'] = _item;
    map['price'] = _price;
    map['date'] = _date;
    map['company'] = _company;
    map['unit'] = _unit;
    return map;
  }

}