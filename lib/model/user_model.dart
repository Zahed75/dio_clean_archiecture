class ResponseUserModel {
  String? message;
  int? count;
  int? page;
  int? pageSize;
  int? numPages;
  String? next;
  Null? previous;
  List<Data>? data;

  ResponseUserModel(
      {this.message,
        this.count,
        this.page,
        this.pageSize,
        this.numPages,
        this.next,
        this.previous,
        this.data});

  ResponseUserModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    count = json['count'];
    page = json['page'];
    pageSize = json['page_size'];
    numPages = json['num_pages'];
    next = json['next'];
    previous = json['previous'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['count'] = this.count;
    data['page'] = this.page;
    data['page_size'] = this.pageSize;
    data['num_pages'] = this.numPages;
    data['next'] = this.next;
    data['previous'] = this.previous;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  User? user;
  Profile? profile;
  List<AccessInfo>? accessInfo;

  Data({this.user, this.profile, this.accessInfo});

  Data.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    profile =
    json['profile'] != null ? new Profile.fromJson(json['profile']) : null;
    if (json['access_info'] != null) {
      accessInfo = <AccessInfo>[];
      json['access_info'].forEach((v) {
        accessInfo!.add(new AccessInfo.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    if (this.profile != null) {
      data['profile'] = this.profile!.toJson();
    }
    if (this.accessInfo != null) {
      data['access_info'] = this.accessInfo!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class User {
  int? id;
  String? username;
  String? firstName;
  String? lastName;
  String? email;
  Platform? role;
  String? staffId;
  Null? designation;
  String? name;
  String? phoneNumber;

  User(
      {this.id,
        this.username,
        this.firstName,
        this.lastName,
        this.email,
        this.role,
        this.staffId,
        this.designation,
        this.name,
        this.phoneNumber});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    username = json['username'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    email = json['email'];
    role = json['role'] != null ? new Platform.fromJson(json['role']) : null;
    staffId = json['staff_id'];
    designation = json['designation'];
    name = json['name'];
    phoneNumber = json['phone_number'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['username'] = this.username;
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['email'] = this.email;
    if (this.role != null) {
      data['role'] = this.role!.toJson();
    }
    data['staff_id'] = this.staffId;
    data['designation'] = this.designation;
    data['name'] = this.name;
    data['phone_number'] = this.phoneNumber;
    return data;
  }
}

class Role {
  int? id;
  String? name;
  Platform? platform;

  Role({this.id, this.name, this.platform});

  Role.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    platform = json['platform'] != null
        ? new Platform.fromJson(json['platform'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    if (this.platform != null) {
      data['platform'] = this.platform!.toJson();
    }
    return data;
  }
}

class Platform {
  int? id;
  String? name;

  Platform({this.id, this.name});

  Platform.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}

class Profile {
  String? phoneNumber;
  int? otp;
  bool? isVerified;

  Profile({this.phoneNumber, this.otp, this.isVerified});

  Profile.fromJson(Map<String, dynamic> json) {
    phoneNumber = json['phone_number'];
    otp = json['otp'];
    isVerified = json['is_verified'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['phone_number'] = this.phoneNumber;
    data['otp'] = this.otp;
    data['is_verified'] = this.isVerified;
    return data;
  }
}

class AccessInfo {
  int? id;
  Platform? platform;
  Platform? role;
  Site? site;
  Permission? permission;
  String? grantedAt;

  AccessInfo(
      {this.id,
        this.platform,
        this.role,
        this.site,
        this.permission,
        this.grantedAt});

  AccessInfo.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    platform = json['platform'] != null
        ? new Platform.fromJson(json['platform'])
        : null;
    role = json['role'] != null ? new Platform.fromJson(json['role']) : null;
    site = json['site'] != null ? new Site.fromJson(json['site']) : null;
    permission = json['permission'] != null
        ? new Permission.fromJson(json['permission'])
        : null;
    grantedAt = json['granted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    if (this.platform != null) {
      data['platform'] = this.platform!.toJson();
    }
    if (this.role != null) {
      data['role'] = this.role!.toJson();
    }
    if (this.site != null) {
      data['site'] = this.site!.toJson();
    }
    if (this.permission != null) {
      data['permission'] = this.permission!.toJson();
    }
    data['granted_at'] = this.grantedAt;
    return data;
  }
}

class Site {
  int? id;
  String? siteCode;
  String? name;

  Site({this.id, this.siteCode, this.name});

  Site.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    siteCode = json['site_code'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['site_code'] = this.siteCode;
    data['name'] = this.name;
    return data;
  }
}

class Permission {
  int? id;
  String? name;
  String? code;

  Permission({this.id, this.name, this.code});

  Permission.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['code'] = this.code;
    return data;
  }
}
