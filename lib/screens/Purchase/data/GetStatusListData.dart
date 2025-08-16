/// id : 1
/// name : "delivered"
/// code : "0"
/// classname : "statustag badge align-middle fs-10 bg-success"

class GetStatusListData {
  GetStatusListData({
      num? id, 
      String? name, 
      String? code, 
      String? classname,}){
    _id = id;
    _name = name;
    _code = code;
    _classname = classname;
}

  GetStatusListData.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _code = json['code'];
    _classname = json['classname'];
  }
  num? _id;
  String? _name;
  String? _code;
  String? _classname;
GetStatusListData copyWith({  num? id,
  String? name,
  String? code,
  String? classname,
}) => GetStatusListData(  id: id ?? _id,
  name: name ?? _name,
  code: code ?? _code,
  classname: classname ?? _classname,
);
  num? get id => _id;
  String? get name => _name;
  String? get code => _code;
  String? get classname => _classname;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['code'] = _code;
    map['classname'] = _classname;
    return map;
  }

}