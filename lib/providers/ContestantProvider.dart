import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:voting_admin/models/Contestant.dart';
import 'package:voting_admin/utils/Consts.dart';
import 'package:voting_admin/utils/Vary.dart';

class Contestantprovider extends ChangeNotifier {
  bool _isLoading = false;
  String _error = "";
  String _msg = "";
  bool _connErr = false;
  Contestant? _cont;
  Contestant? get cont => _cont;
  bool get connErr => _connErr;
  String get error => _error;
  bool get isLoading => _isLoading;
  String get msg => _msg;
  final vary = new Vary();

  Future<bool> getCont(id) async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    final uri = Uri.parse("$API_URL/cont/$id");
    final headers = await vary.getHeaders();
    try {
      final response = await http.get(uri, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        _msg = data["msg"];
        _cont = Contestant.fromJson(data["result"]);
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

  Future<bool> drop(id) async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    final uri = Uri.parse("$API_URL/cont");
    final headers = await vary.getHeaders();
    final json = jsonEncode({"id": id});
    try {
      final response = await http.delete(uri, body: json, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        _msg = data["msg"];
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

  Future<bool> update(json) async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    final uri = Uri.parse("$API_URL/cont");
    final headers = await vary.getHeaders();
    try {
      final response = await http.patch(uri, body: json, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        _msg = data["msg"];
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

  Future<bool> create(json) async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    final uri = Uri.parse("$API_URL/cont");
    final headers = await vary.getHeaders();
    try {
      final response = await http.post(uri, body: json, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        _msg = data["msg"];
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

  changeLoading(bol) {
    _isLoading = bol;
    notifyListeners();
  }
}
