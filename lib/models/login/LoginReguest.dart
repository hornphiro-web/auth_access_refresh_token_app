class LoginReguest {
  LoginReguest({
      this.phoneNumber, 
      this.password,});

  LoginReguest.fromJson(dynamic json) {
    phoneNumber = json['phoneNumber'];
    password = json['password'];
  }
  String? phoneNumber;
  String? password;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['phoneNumber'] = phoneNumber;
    map['password'] = password;
    return map;
  }

}