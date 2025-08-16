/// project_count : 1
/// project_ongoing_count : 1
/// project_completed_count : 0
/// sub_labour_count : 6
/// company_labour_count : 1
/// material_request_count : 3

class GetDashboardData {
  GetDashboardData({
    num? projectCount,
    num? projectOngoingCount,
    num? projectCompletedCount,
    num? subLabourCount,
    num? companyLabourCount,
    num? materialRequestCount,}){
    _projectCount = projectCount;
    _projectOngoingCount = projectOngoingCount;
    _projectCompletedCount = projectCompletedCount;
    _subLabourCount = subLabourCount;
    _companyLabourCount = companyLabourCount;
    _materialRequestCount = materialRequestCount;
  }

  GetDashboardData.fromJson(dynamic json) {
    _projectCount = json['project_count'];
    _projectOngoingCount = json['project_ongoing_count'];
    _projectCompletedCount = json['project_completed_count'];
    _subLabourCount = json['sub_labour_count'];
    _companyLabourCount = json['company_labour_count'];
    _materialRequestCount = json['material_request_count'];
  }
  num? _projectCount;
  num? _projectOngoingCount;
  num? _projectCompletedCount;
  num? _subLabourCount;
  num? _companyLabourCount;
  num? _materialRequestCount;
  GetDashboardData copyWith({  num? projectCount,
    num? projectOngoingCount,
    num? projectCompletedCount,
    num? subLabourCount,
    num? companyLabourCount,
    num? materialRequestCount,
  }) => GetDashboardData(  projectCount: projectCount ?? _projectCount,
    projectOngoingCount: projectOngoingCount ?? _projectOngoingCount,
    projectCompletedCount: projectCompletedCount ?? _projectCompletedCount,
    subLabourCount: subLabourCount ?? _subLabourCount,
    companyLabourCount: companyLabourCount ?? _companyLabourCount,
    materialRequestCount: materialRequestCount ?? _materialRequestCount,
  );
  num? get projectCount => _projectCount;
  num? get projectOngoingCount => _projectOngoingCount;
  num? get projectCompletedCount => _projectCompletedCount;
  num? get subLabourCount => _subLabourCount;
  num? get companyLabourCount => _companyLabourCount;
  num? get materialRequestCount => _materialRequestCount;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['project_count'] = _projectCount;
    map['project_ongoing_count'] = _projectOngoingCount;
    map['project_completed_count'] = _projectCompletedCount;
    map['sub_labour_count'] = _subLabourCount;
    map['company_labour_count'] = _companyLabourCount;
    map['material_request_count'] = _materialRequestCount;
    return map;
  }

}
