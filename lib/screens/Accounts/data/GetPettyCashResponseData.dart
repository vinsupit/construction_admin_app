/// id : 1
/// amount : "456.00"
/// attachment : "/media/doc/Nithya_.png"
/// company : 1
/// date : "2024-06-10"
/// employee : [{"id":5,"name":"dfhjadhiji"}]
/// particular : "5466"
/// site_location : [{"id":2,"name":"fsrwrewrewe"}]
/// payment_method : [{"id":1,"name":"offline"}]

class GetPettyCashResponseData {
  GetPettyCashResponseData({
      num? id, 
      String? amount, 
      String? attachment, 
      num? company, 
      String? date, 
      List<Employee>? employee, 
      String? particular, 
      List<SiteLocation>? siteLocation, 
      List<PaymentMethod>? paymentMethod,}){
    _id = id;
    _amount = amount;
    _attachment = attachment;
    _company = company;
    _date = date;
    _employee = employee;
    _particular = particular;
    _siteLocation = siteLocation;
    _paymentMethod = paymentMethod;
}

  GetPettyCashResponseData.fromJson(dynamic json) {
    _id = json['id'];
    _amount = json['amount'];
    _attachment = json['attachment'];
    _company = json['company'];
    _date = json['date'];
    if (json['employee'] != null) {
      _employee = [];
      json['employee'].forEach((v) {
        _employee?.add(Employee.fromJson(v));
      });
    }
    _particular = json['particular'];
    if (json['site_location'] != null) {
      _siteLocation = [];
      json['site_location'].forEach((v) {
        _siteLocation?.add(SiteLocation.fromJson(v));
      });
    }
    if (json['payment_method'] != null) {
      _paymentMethod = [];
      json['payment_method'].forEach((v) {
        _paymentMethod?.add(PaymentMethod.fromJson(v));
      });
    }
  }
  num? _id;
  String? _amount;
  String? _attachment;
  num? _company;
  String? _date;
  List<Employee>? _employee;
  String? _particular;
  List<SiteLocation>? _siteLocation;
  List<PaymentMethod>? _paymentMethod;
GetPettyCashResponseData copyWith({  num? id,
  String? amount,
  String? attachment,
  num? company,
  String? date,
  List<Employee>? employee,
  String? particular,
  List<SiteLocation>? siteLocation,
  List<PaymentMethod>? paymentMethod,
}) => GetPettyCashResponseData(  id: id ?? _id,
  amount: amount ?? _amount,
  attachment: attachment ?? _attachment,
  company: company ?? _company,
  date: date ?? _date,
  employee: employee ?? _employee,
  particular: particular ?? _particular,
  siteLocation: siteLocation ?? _siteLocation,
  paymentMethod: paymentMethod ?? _paymentMethod,
);
  num? get id => _id;
  String? get amount => _amount;
  String? get attachment => _attachment;
  num? get company => _company;
  String? get date => _date;
  List<Employee>? get employee => _employee;
  String? get particular => _particular;
  List<SiteLocation>? get siteLocation => _siteLocation;
  List<PaymentMethod>? get paymentMethod => _paymentMethod;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['amount'] = _amount;
    map['attachment'] = _attachment;
    map['company'] = _company;
    map['date'] = _date;
    if (_employee != null) {
      map['employee'] = _employee?.map((v) => v.toJson()).toList();
    }
    map['particular'] = _particular;
    if (_siteLocation != null) {
      map['site_location'] = _siteLocation?.map((v) => v.toJson()).toList();
    }
    if (_paymentMethod != null) {
      map['payment_method'] = _paymentMethod?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : 1
/// name : "offline"

class PaymentMethod {
  PaymentMethod({
      num? id, 
      String? name,}){
    _id = id;
    _name = name;
}

  PaymentMethod.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
  }
  num? _id;
  String? _name;
PaymentMethod copyWith({  num? id,
  String? name,
}) => PaymentMethod(  id: id ?? _id,
  name: name ?? _name,
);
  num? get id => _id;
  String? get name => _name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    return map;
  }

}

/// id : 2
/// name : "fsrwrewrewe"

class SiteLocation {
  SiteLocation({
      num? id, 
      String? name,}){
    _id = id;
    _name = name;
}

  SiteLocation.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
  }
  num? _id;
  String? _name;
SiteLocation copyWith({  num? id,
  String? name,
}) => SiteLocation(  id: id ?? _id,
  name: name ?? _name,
);
  num? get id => _id;
  String? get name => _name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    return map;
  }

}

/// id : 5
/// name : "dfhjadhiji"

class Employee {
  Employee({
      num? id, 
      String? name,}){
    _id = id;
    _name = name;
}

  Employee.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
  }
  num? _id;
  String? _name;
Employee copyWith({  num? id,
  String? name,
}) => Employee(  id: id ?? _id,
  name: name ?? _name,
);
  num? get id => _id;
  String? get name => _name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    return map;
  }

}