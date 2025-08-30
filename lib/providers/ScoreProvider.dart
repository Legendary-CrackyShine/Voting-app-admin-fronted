import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:voting_admin/models/Vote.dart';
import 'package:voting_admin/utils/Consts.dart';
import 'package:voting_admin/utils/Vary.dart';

class Scoreprovider extends ChangeNotifier {
  bool _connErr = false;
  bool _isLoading = false;
  String _error = "";
  String _msg = "";
  int _currIndex = 10;

  int get currIndex => _currIndex;
  bool get isLoading => _isLoading;
  bool get connErr => _connErr;
  List<Vote> _votes = [];
  List<Vote> get votes => _votes;
  String get msg => _msg;
  String get error => _error;
  final vary = new Vary();
  changeCurrIndex(index) {
    _currIndex = index;
    notifyListeners();
  }

  Future<bool> getScore(id) async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    final uri = Uri.parse("$API_URL/score/$id");
    final headers = await vary.getHeaders();
    try {
      final response = await http.get(uri, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        _msg = data["msg"];
        var lisy = data["result"] as List;
        _votes = lisy.map((e) => Vote.fromJson(e)).toList();
        isSuccess = true;
      } else {
        _error = data["msg"];
      }
    } catch (e) {
      _error = e.toString();
      _connErr = true;
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return isSuccess;
  }
}
