import 'package:auth_access_refresh_token_app/models/login/LoginReguest.dart';
import 'package:auth_access_refresh_token_app/models/login/LoginRespone.dart';


abstract class ApiService {
  Future<LoginRespone> login({LoginReguest? body});
}