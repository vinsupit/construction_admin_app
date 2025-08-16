/// id : 1
/// name : "offline"
/// code : "0"

class GetPaymentData {
  GetPaymentData({
      num? id, 
      String? name, 
      String? code,}){
    _id = id;
    _name = name;
    _code = code;
}

  GetPaymentData.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _code = json['code'];
  }
  num? _id;
  String? _name;
  String? _code;
GetPaymentData copyWith({  num? id,
  String? name,
  String? code,
}) => GetPaymentData(  id: id ?? _id,
  name: name ?? _name,
  code: code ?? _code,
);
  num? get id => _id;
  String? get name => _name;
  String? get code => _code;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['code'] = _code;
    return map;
  }

}