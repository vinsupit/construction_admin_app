
class GetProjectList {
  List<Projects>? projects;
  List<OngoingProjects>? ongoingProjects;
  List<CompletedProjects>? completedProjects;

  GetProjectList({this.projects, this.ongoingProjects, this.completedProjects});

  GetProjectList.fromJson(Map<String, dynamic> json) {
    if (json['projects'] != null) {
      projects = <Projects>[];
      json['projects'].forEach((v) {
        projects!.add(new Projects.fromJson(v));
      });
    }
    if (json['ongoing_projects'] != null) {
      ongoingProjects = <OngoingProjects>[];
      json['ongoing_projects'].forEach((v) {
        ongoingProjects!.add(new OngoingProjects.fromJson(v));
      });
    }
    if (json['completed_projects'] != null) {
      completedProjects = <CompletedProjects>[];
      json['completed_projects'].forEach((v) {
        completedProjects!.add(new CompletedProjects.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.projects != null) {
      data['projects'] = this.projects!.map((v) => v.toJson()).toList();
    }
    if (this.ongoingProjects != null) {
      data['ongoing_projects'] =
          this.ongoingProjects!.map((v) => v.toJson()).toList();
    }
    if (this.completedProjects != null) {
      data['completed_projects'] =
          this.completedProjects!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Projects {
  int? id;
  String? client;
  String? contactNo;
  String? address;
  String? projName;
  String? siteLocation;
  String? startDate;
  String? endDate;
  String? estimation;
  String? modeldesign;
  String? aggeaments;
  int? company;
  int? incharge;
  int? duration;
  int? priority;
  String? projCategory;
  int? status;
  String? statusName;

  Projects({
    this.id,
    this.client,
    this.contactNo,
    this.address,
    this.projName,
    this.siteLocation,
    this.startDate,
    this.endDate,
    this.estimation,
    this.modeldesign,
    this.aggeaments,
    this.company,
    this.incharge,
    this.duration,
    this.priority,
    this.projCategory,
    this.status,
    this.statusName,
  });

  Projects.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    client = json['client'];
    contactNo = json['contact_no'];
    address = json['address'];
    projName = json['proj_name'];
    siteLocation = json['site_location'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    estimation = json['estimation'];
    modeldesign = json['modeldesign'];
    aggeaments = json['aggeaments'];
    company = json['company'];
    incharge = json['incharge'];
    duration = json['duration'];
    priority = json['priority'];
    projCategory = json['proj_category'];
    status = json['status'];
    statusName = json['status_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['client'] = this.client;
    data['contact_no'] = this.contactNo;
    data['address'] = this.address;
    data['proj_name'] = this.projName;
    data['site_location'] = this.siteLocation;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    data['estimation'] = this.estimation;
    data['modeldesign'] = this.modeldesign;
    data['aggeaments'] = this.aggeaments;
    data['company'] = this.company;
    data['incharge'] = this.incharge;
    data['duration'] = this.duration;
    data['priority'] = this.priority;
    data['proj_category'] = this.projCategory;
    data['status'] = this.status;
    data['status_name'] = this.statusName;
    return data;
  }
}


class OngoingProjects  {
  int? id;
  String? client;
  String? contactNo;
  String? address;
  String? projName;
  String? siteLocation;
  String? startDate;
  String? endDate;
  String? estimation;
  String? modeldesign;
  String? aggeaments;
  int? company;
  int? incharge;
  int? duration;
  int? priority;
  String? projCategory;
  int? status;
  String? statusName;

  OngoingProjects ({
    this.id,
    this.client,
    this.contactNo,
    this.address,
    this.projName,
    this.siteLocation,
    this.startDate,
    this.endDate,
    this.estimation,
    this.modeldesign,
    this.aggeaments,
    this.company,
    this.incharge,
    this.duration,
    this.priority,
    this.projCategory,
    this.status,
    this.statusName,
  });

  OngoingProjects .fromJson(Map<String, dynamic> json) {
    id = json['id'];
    client = json['client'];
    contactNo = json['contact_no'];
    address = json['address'];
    projName = json['proj_name'];
    siteLocation = json['site_location'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    estimation = json['estimation'];
    modeldesign = json['modeldesign'];
    aggeaments = json['aggeaments'];
    company = json['company'];
    incharge = json['incharge'];
    duration = json['duration'];
    priority = json['priority'];
    projCategory = json['proj_category'];
    status = json['status'];
    statusName = json['status_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['client'] = this.client;
    data['contact_no'] = this.contactNo;
    data['address'] = this.address;
    data['proj_name'] = this.projName;
    data['site_location'] = this.siteLocation;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    data['estimation'] = this.estimation;
    data['modeldesign'] = this.modeldesign;
    data['aggeaments'] = this.aggeaments;
    data['company'] = this.company;
    data['incharge'] = this.incharge;
    data['duration'] = this.duration;
    data['priority'] = this.priority;
    data['proj_category'] = this.projCategory;
    data['status'] = this.status;
    data['status_name'] = this.statusName;
    return data;
  }
}

class CompletedProjects  {
  int? id;
  String? client;
  String? contactNo;
  String? address;
  String? projName;
  String? siteLocation;
  String? startDate;
  String? endDate;
  String? estimation;
  String? modeldesign;
  String? aggeaments;
  int? company;
  int? incharge;
  int? duration;
  int? priority;
  String? projCategory;
  int? status;
  String? statusName;

  CompletedProjects ({
    this.id,
    this.client,
    this.contactNo,
    this.address,
    this.projName,
    this.siteLocation,
    this.startDate,
    this.endDate,
    this.estimation,
    this.modeldesign,
    this.aggeaments,
    this.company,
    this.incharge,
    this.duration,
    this.priority,
    this.projCategory,
    this.status,
    this.statusName,
  });

  CompletedProjects .fromJson(Map<String, dynamic> json) {
    id = json['id'];
    client = json['client'];
    contactNo = json['contact_no'];
    address = json['address'];
    projName = json['proj_name'];
    siteLocation = json['site_location'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    estimation = json['estimation'];
    modeldesign = json['modeldesign'];
    aggeaments = json['aggeaments'];
    company = json['company'];
    incharge = json['incharge'];
    duration = json['duration'];
    priority = json['priority'];
    projCategory = json['proj_category'];
    status = json['status'];
    statusName = json['status_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['client'] = this.client;
    data['contact_no'] = this.contactNo;
    data['address'] = this.address;
    data['proj_name'] = this.projName;
    data['site_location'] = this.siteLocation;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    data['estimation'] = this.estimation;
    data['modeldesign'] = this.modeldesign;
    data['aggeaments'] = this.aggeaments;
    data['company'] = this.company;
    data['incharge'] = this.incharge;
    data['duration'] = this.duration;
    data['priority'] = this.priority;
    data['proj_category'] = this.projCategory;
    data['status'] = this.status;
    data['status_name'] = this.statusName;
    return data;
  }
}