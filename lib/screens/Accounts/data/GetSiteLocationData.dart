/// id : 2
/// name : "tenkasi"
/// site_location : "fsrwrewrewe"

class GetSiteLocationData {
  GetSiteLocationData({
      num? id, 
      String? name, 
      String? siteLocation,}){
    _id = id;
    _name = name;
    _siteLocation = siteLocation;
}

  GetSiteLocationData.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _siteLocation = json['site_location'];
  }
  num? _id;
  String? _name;
  String? _siteLocation;
GetSiteLocationData copyWith({  num? id,
  String? name,
  String? siteLocation,
}) => GetSiteLocationData(  id: id ?? _id,
  name: name ?? _name,
  siteLocation: siteLocation ?? _siteLocation,
);
  num? get id => _id;
  String? get name => _name;
  String? get siteLocation => _siteLocation;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['site_location'] = _siteLocation;
    return map;
  }

}