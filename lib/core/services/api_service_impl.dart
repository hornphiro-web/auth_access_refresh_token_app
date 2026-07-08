import 'dart:convert';

import 'package:auth_access_refresh_token_app/core/services/api_service.dart';
import 'package:auth_access_refresh_token_app/models/login/LoginReguest.dart';
import 'package:auth_access_refresh_token_app/models/login/LoginRespone.dart';
import 'package:http/http.dart' as httpClient;

import '../../constants/constant_uri.dart';

class ApiServiceImpl extends ApiService {
  @override
  Future<LoginRespone> login({LoginReguest? body}) async {
    var url = Uri.parse(ConstantUri.login);
    var respone = await httpClient.post(url, body: jsonEncode(body!.toJson()));
    if (respone.statusCode == 200) {
      var loginRespone = LoginRespone.fromJson(jsonEncode(respone.body));
      return loginRespone;
    }
    return LoginRespone();
  }
}
