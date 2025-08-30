import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:voting_admin/models/User.dart';
import 'package:voting_admin/utils/Consts.dart';
import 'package:voting_admin/utils/Vary.dart';

class Userprovider extends ChangeNotifier {
  int _currPage = 1;
  int _totalPages = 1;
  String _email = "";
  String _name = "";
  String _role = "NORMAL";
  String _code = "";
  bool _isLoading = false;
  bool _isLoginEnable = false;
  bool _isSubmitted = false;
  String _error = "";
  String _msg = "";
  String _codeErr = "";
  List<User> _users = [];
  int _countdown = 0; // countdown timer value
  Timer? _timer;
  int get totalPages => _totalPages;

  int get currPage => _currPage;
  String get name => _name;
  String get role => _role;
  String get error => _error;
  String get email => _email;
  String get code => _code;
  bool _connErr = false;
  bool get connErr => _connErr;

  String get codeErr => _codeErr;
  bool get isLoading => _isLoading;
  bool get isLoginEnable => _isLoginEnable;
  bool get isSubmitted => _isSubmitted;
  List<User> get users => _users;
  String get msg => _msg;
  int get countdown => _countdown;

  final vary = new Vary();

  void startCountdown(int seconds) {
    _countdown = seconds;
    notifyListeners();

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown > 0) {
        _countdown--;
        notifyListeners();
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<bool> getOtp() async {
    notifyListeners();
    bool isSuccess = false;
    final userData = jsonEncode({"email": email});
    final uri = Uri.parse("$API_URL/user/getotp");
    final headers = await vary.getHeaders();
    try {
      final response = await http.post(uri, body: userData, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        _msg = data["msg"];
        isSuccess = true;
      } else {
        _error = data["msg"];
      }
    } catch (e) {
      _error = e.toString();
    }
    return isSuccess;
  }

  Future<bool> checkToken() async {
    bool isSuccess = false;
    final uri = Uri.parse("$API_URL/user/checkToken");
    final headers = await vary.getHeaders();
    try {
      final response = await http.post(uri, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        isSuccess = true;
      }
    } catch (e) {
      _error = e.toString();
    }
    return isSuccess;
  }

  Future<bool> login() async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    final userData = jsonEncode({"email": email, "code": code});
    final uri = Uri.parse("$API_URL/user/login");
    final headers = await vary.getHeaders();
    try {
      final response = await http.post(uri, body: userData, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        _msg = data["msg"];
        await vary.saveToken(data["result"]);
        isSuccess = true;
      } else {
        _error = data["msg"];
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return isSuccess;
  }

  Future<bool> register() async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    final userData = jsonEncode({"name": name, "email": email, "role": role});
    final uri = Uri.parse("$API_URL/user");
    final headers = await vary.getHeaders();
    try {
      final response = await http.post(uri, body: userData, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        _msg = data["msg"];
        isSuccess = true;
        getPagiUser();
      } else {
        _error = data["msg"];
      }
    } catch (e) {
      _connErr = true;
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return isSuccess;
  }

  Future<bool> update(json) async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    final uri = Uri.parse("$API_URL/user");
    final headers = await vary.getHeaders();
    try {
      final response = await http.patch(uri, body: json, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        _msg = data["msg"];
        isSuccess = true;
        getPagiUser();
      } else {
        _error = data["msg"];
      }
    } catch (e) {
      _connErr = true;
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return isSuccess;
  }

  Future<bool> drop(id) async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    final userData = jsonEncode({"id": id});
    final uri = Uri.parse("$API_URL/user");
    final headers = await vary.getHeaders();
    try {
      final response = await http.delete(uri, body: userData, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        _msg = data["msg"];
        isSuccess = true;
        getPagiUser();
      } else {
        _error = data["msg"];
      }
    } catch (e) {
      _connErr = true;
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return isSuccess;
  }

  Future<bool> getPagiUser() async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    final uri = Uri.parse("$API_URL/user/$currPage");
    final headers = await vary.getHeaders();
    try {
      final response = await http.get(uri, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        var lisy = data["result"]["users"] as List;
        _users = lisy.map((e) => User.fromJson(e)).toList();
        _currPage = data["result"]["currentPage"];
        _totalPages = data["result"]["totalPages"];
        isSuccess = true;
      } else {
        _error = data["msg"];
      }
    } catch (e) {
      _connErr = true;
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return isSuccess;
  }

  Future<bool> searchUser(query) async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    var json = jsonEncode({"query": query});
    final uri = Uri.parse("$API_URL/search/$currPage");
    final headers = await vary.getHeaders();
    try {
      final response = await http.post(uri, body: json, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        var lisy = data["result"]["users"] as List;
        _users = lisy.map((e) => User.fromJson(e)).toList();
        _currPage = data["result"]["currentPage"];

        _totalPages = data["result"]["totalPages"] ?? 1;
        isSuccess = true;
      } else {
        _error = data["msg"];
      }
    } catch (e) {
      _connErr = true;
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return isSuccess;
  }

  changeCurrPage(page) {
    _currPage = page;
  }

  setCodeErr(String err) {
    _codeErr = err;
    notifyListeners();
  }

  changeEmail(email) {
    _email = email;
    notifyListeners();
  }

  changeName(name) {
    _name = name;
    notifyListeners();
  }

  changeRole(role) {
    _role = role;
    notifyListeners();
  }

  changeSubmitted(value) {
    _isSubmitted = value;
  }

  changeCode(code) {
    _code = code;
    if (_code.length == 6) {
      _isLoginEnable = true;
    } else {
      _isLoginEnable = false;
    }
    notifyListeners();
  }

  Future<void> retryAll() async {
    _connErr = false;
    _isLoading = true;
    notifyListeners();
    try {
      final ok1 = await getPagiUser();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
