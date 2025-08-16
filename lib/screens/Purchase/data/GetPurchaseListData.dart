/// count : 2
/// next : null
/// previous : null
/// results : [{"id":2,"get_purchase_items":[{"id":2,"qty":"1.00","price":"678.00","sub_total":"678.00","for_site":true,"invoice":2,"item":3,"inventory":2,"unit":1,"item_name":"jally","unit_name":"kg"}],"vendor_company":"qwer","gst":"1222","tax":"100.00","contact_no":"6777788888","invoice_id":"12","created_at":"2024-06-09","total_amount":"678.00","paid":"678.00","pending":"0.00","is_delivered":true,"site":1,"vendor":1,"company":1,"status":1,"vendor_name":"muthu","status_name":"delivered","status_code":"0","status_class":"statustag badge align-middle fs-10 bg-success"},{"id":1,"get_purchase_items":[{"id":1,"qty":"2.00","price":"33.00","sub_total":"66.00","for_site":true,"invoice":1,"item":3,"inventory":1,"unit":3,"item_name":"jally","unit_name":"meter"}],"vendor_company":"sds","gst":"111","tax":"3.00","contact_no":"9361616911","invoice_id":"33","created_at":"2024-06-06","total_amount":"66.00","paid":"333.00","pending":"-267.00","is_delivered":true,"site":1,"vendor":1,"company":1,"status":2,"vendor_name":"muthu","status_name":"dispatched","status_code":"1","status_class":"statustag badge align-middle fs-10 bg-primary"}]
/// total_purchase_amount : 744.0
/// total_purchase_paid_amount : 1011.0

class GetPurchaseListData {
  GetPurchaseListData({
      num? count, 
      dynamic next, 
      dynamic previous, 
      List<Results>? results, 
      num? totalPurchaseAmount, 
      num? totalPurchasePaidAmount,}){
    _count = count;
    _next = next;
    _previous = previous;
    _results = results;
    _totalPurchaseAmount = totalPurchaseAmount;
    _totalPurchasePaidAmount = totalPurchasePaidAmount;
}

  GetPurchaseListData.fromJson(dynamic json) {
    _count = json['count'];
    _next = json['next'];
    _previous = json['previous'];
    if (json['results'] != null) {
      _results = [];
      json['results'].forEach((v) {
        _results?.add(Results.fromJson(v));
      });
    }
    _totalPurchaseAmount = json['total_purchase_amount'];
    _totalPurchasePaidAmount = json['total_purchase_paid_amount'];
  }
  num? _count;
  dynamic _next;
  dynamic _previous;
  List<Results>? _results;
  num? _totalPurchaseAmount;
  num? _totalPurchasePaidAmount;
GetPurchaseListData copyWith({  num? count,
  dynamic next,
  dynamic previous,
  List<Results>? results,
  num? totalPurchaseAmount,
  num? totalPurchasePaidAmount,
}) => GetPurchaseListData(  count: count ?? _count,
  next: next ?? _next,
  previous: previous ?? _previous,
  results: results ?? _results,
  totalPurchaseAmount: totalPurchaseAmount ?? _totalPurchaseAmount,
  totalPurchasePaidAmount: totalPurchasePaidAmount ?? _totalPurchasePaidAmount,
);
  num? get count => _count;
  dynamic get next => _next;
  dynamic get previous => _previous;
  List<Results>? get results => _results;
  num? get totalPurchaseAmount => _totalPurchaseAmount;
  num? get totalPurchasePaidAmount => _totalPurchasePaidAmount;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['count'] = _count;
    map['next'] = _next;
    map['previous'] = _previous;
    if (_results != null) {
      map['results'] = _results?.map((v) => v.toJson()).toList();
    }
    map['total_purchase_amount'] = _totalPurchaseAmount;
    map['total_purchase_paid_amount'] = _totalPurchasePaidAmount;
    return map;
  }

}

/// id : 2
/// get_purchase_items : [{"id":2,"qty":"1.00","price":"678.00","sub_total":"678.00","for_site":true,"invoice":2,"item":3,"inventory":2,"unit":1,"item_name":"jally","unit_name":"kg"}]
/// vendor_company : "qwer"
/// gst : "1222"
/// tax : "100.00"
/// contact_no : "6777788888"
/// invoice_id : "12"
/// created_at : "2024-06-09"
/// total_amount : "678.00"
/// paid : "678.00"
/// pending : "0.00"
/// is_delivered : true
/// site : 1
/// vendor : 1
/// company : 1
/// status : 1
/// vendor_name : "muthu"
/// status_name : "delivered"
/// status_code : "0"
/// status_class : "statustag badge align-middle fs-10 bg-success"

class Results {
  Results({
      num? id, 
      List<GetPurchaseItems>? getPurchaseItems, 
      String? vendorCompany, 
      String? gst, 
      String? tax, 
      String? contactNo, 
      String? invoiceId, 
      String? createdAt, 
      String? totalAmount, 
      String? paid, 
      String? pending, 
      bool? isDelivered, 
      num? site, 
      num? vendor, 
      num? company, 
      num? status, 
      String? vendorName, 
      String? statusName, 
      String? statusCode, 
      String? statusClass,}){
    _id = id;
    _getPurchaseItems = getPurchaseItems;
    _vendorCompany = vendorCompany;
    _gst = gst;
    _tax = tax;
    _contactNo = contactNo;
    _invoiceId = invoiceId;
    _createdAt = createdAt;
    _totalAmount = totalAmount;
    _paid = paid;
    _pending = pending;
    _isDelivered = isDelivered;
    _site = site;
    _vendor = vendor;
    _company = company;
    _status = status;
    _vendorName = vendorName;
    _statusName = statusName;
    _statusCode = statusCode;
    _statusClass = statusClass;
}

  Results.fromJson(dynamic json) {
    _id = json['id'];
    if (json['get_purchase_items'] != null) {
      _getPurchaseItems = [];
      json['get_purchase_items'].forEach((v) {
        _getPurchaseItems?.add(GetPurchaseItems.fromJson(v));
      });
    }
    _vendorCompany = json['vendor_company'];
    _gst = json['gst'];
    _tax = json['tax'];
    _contactNo = json['contact_no'];
    _invoiceId = json['invoice_id'];
    _createdAt = json['created_at'];
    _totalAmount = json['total_amount'];
    _paid = json['paid'];
    _pending = json['pending'];
    _isDelivered = json['is_delivered'];
    _site = json['site'];
    _vendor = json['vendor'];
    _company = json['company'];
    _status = json['status'];
    _vendorName = json['vendor_name'];
    _statusName = json['status_name'];
    _statusCode = json['status_code'];
    _statusClass = json['status_class'];
  }
  num? _id;
  List<GetPurchaseItems>? _getPurchaseItems;
  String? _vendorCompany;
  String? _gst;
  String? _tax;
  String? _contactNo;
  String? _invoiceId;
  String? _createdAt;
  String? _totalAmount;
  String? _paid;
  String? _pending;
  bool? _isDelivered;
  num? _site;
  num? _vendor;
  num? _company;
  num? _status;
  String? _vendorName;
  String? _statusName;
  String? _statusCode;
  String? _statusClass;
Results copyWith({  num? id,
  List<GetPurchaseItems>? getPurchaseItems,
  String? vendorCompany,
  String? gst,
  String? tax,
  String? contactNo,
  String? invoiceId,
  String? createdAt,
  String? totalAmount,
  String? paid,
  String? pending,
  bool? isDelivered,
  num? site,
  num? vendor,
  num? company,
  num? status,
  String? vendorName,
  String? statusName,
  String? statusCode,
  String? statusClass,
}) => Results(  id: id ?? _id,
  getPurchaseItems: getPurchaseItems ?? _getPurchaseItems,
  vendorCompany: vendorCompany ?? _vendorCompany,
  gst: gst ?? _gst,
  tax: tax ?? _tax,
  contactNo: contactNo ?? _contactNo,
  invoiceId: invoiceId ?? _invoiceId,
  createdAt: createdAt ?? _createdAt,
  totalAmount: totalAmount ?? _totalAmount,
  paid: paid ?? _paid,
  pending: pending ?? _pending,
  isDelivered: isDelivered ?? _isDelivered,
  site: site ?? _site,
  vendor: vendor ?? _vendor,
  company: company ?? _company,
  status: status ?? _status,
  vendorName: vendorName ?? _vendorName,
  statusName: statusName ?? _statusName,
  statusCode: statusCode ?? _statusCode,
  statusClass: statusClass ?? _statusClass,
);
  num? get id => _id;
  List<GetPurchaseItems>? get getPurchaseItems => _getPurchaseItems;
  String? get vendorCompany => _vendorCompany;
  String? get gst => _gst;
  String? get tax => _tax;
  String? get contactNo => _contactNo;
  String? get invoiceId => _invoiceId;
  String? get createdAt => _createdAt;
  String? get totalAmount => _totalAmount;
  String? get paid => _paid;
  String? get pending => _pending;
  bool? get isDelivered => _isDelivered;
  num? get site => _site;
  num? get vendor => _vendor;
  num? get company => _company;
  num? get status => _status;
  String? get vendorName => _vendorName;
  String? get statusName => _statusName;
  String? get statusCode => _statusCode;
  String? get statusClass => _statusClass;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    if (_getPurchaseItems != null) {
      map['get_purchase_items'] = _getPurchaseItems?.map((v) => v.toJson()).toList();
    }
    map['vendor_company'] = _vendorCompany;
    map['gst'] = _gst;
    map['tax'] = _tax;
    map['contact_no'] = _contactNo;
    map['invoice_id'] = _invoiceId;
    map['created_at'] = _createdAt;
    map['total_amount'] = _totalAmount;
    map['paid'] = _paid;
    map['pending'] = _pending;
    map['is_delivered'] = _isDelivered;
    map['site'] = _site;
    map['vendor'] = _vendor;
    map['company'] = _company;
    map['status'] = _status;
    map['vendor_name'] = _vendorName;
    map['status_name'] = _statusName;
    map['status_code'] = _statusCode;
    map['status_class'] = _statusClass;
    return map;
  }

}

/// id : 2
/// qty : "1.00"
/// price : "678.00"
/// sub_total : "678.00"
/// for_site : true
/// invoice : 2
/// item : 3
/// inventory : 2
/// unit : 1
/// item_name : "jally"
/// unit_name : "kg"

class GetPurchaseItems {
  GetPurchaseItems({
      num? id, 
      String? qty, 
      String? price, 
      String? subTotal, 
      bool? forSite, 
      num? invoice, 
      num? item, 
      num? inventory, 
      num? unit, 
      String? itemName, 
      String? unitName,}){
    _id = id;
    _qty = qty;
    _price = price;
    _subTotal = subTotal;
    _forSite = forSite;
    _invoice = invoice;
    _item = item;
    _inventory = inventory;
    _unit = unit;
    _itemName = itemName;
    _unitName = unitName;
}

  GetPurchaseItems.fromJson(dynamic json) {
    _id = json['id'];
    _qty = json['qty'];
    _price = json['price'];
    _subTotal = json['sub_total'];
    _forSite = json['for_site'];
    _invoice = json['invoice'];
    _item = json['item'];
    _inventory = json['inventory'];
    _unit = json['unit'];
    _itemName = json['item_name'];
    _unitName = json['unit_name'];
  }
  num? _id;
  String? _qty;
  String? _price;
  String? _subTotal;
  bool? _forSite;
  num? _invoice;
  num? _item;
  num? _inventory;
  num? _unit;
  String? _itemName;
  String? _unitName;
GetPurchaseItems copyWith({  num? id,
  String? qty,
  String? price,
  String? subTotal,
  bool? forSite,
  num? invoice,
  num? item,
  num? inventory,
  num? unit,
  String? itemName,
  String? unitName,
}) => GetPurchaseItems(  id: id ?? _id,
  qty: qty ?? _qty,
  price: price ?? _price,
  subTotal: subTotal ?? _subTotal,
  forSite: forSite ?? _forSite,
  invoice: invoice ?? _invoice,
  item: item ?? _item,
  inventory: inventory ?? _inventory,
  unit: unit ?? _unit,
  itemName: itemName ?? _itemName,
  unitName: unitName ?? _unitName,
);
  num? get id => _id;
  String? get qty => _qty;
  String? get price => _price;
  String? get subTotal => _subTotal;
  bool? get forSite => _forSite;
  num? get invoice => _invoice;
  num? get item => _item;
  num? get inventory => _inventory;
  num? get unit => _unit;
  String? get itemName => _itemName;
  String? get unitName => _unitName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['qty'] = _qty;
    map['price'] = _price;
    map['sub_total'] = _subTotal;
    map['for_site'] = _forSite;
    map['invoice'] = _invoice;
    map['item'] = _item;
    map['inventory'] = _inventory;
    map['unit'] = _unit;
    map['item_name'] = _itemName;
    map['unit_name'] = _unitName;
    return map;
  }

}