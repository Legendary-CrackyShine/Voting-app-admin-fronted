import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:voting_admin/models/Event.dart';
import 'package:voting_admin/models/Level.dart';
import 'package:voting_admin/models/User.dart';
import 'package:voting_admin/utils/Consts.dart';
import 'package:voting_admin/utils/Vary.dart';

class Eventprovider extends ChangeNotifier {
  bool _connErr = false;
  bool _isLoading = false;
  String _error = "";
  String _msg = "";
  List<Level> _levels = [];
  List<User> _users = [];
  bool get isLoading => _isLoading;
  bool get connErr => _connErr;

  String get msg => _msg;
  String get error => _error;
  List<Level> get levels => _levels;
  List<User> get users => _users;
  final vary = new Vary();
  Event _event = Event.empty();
  Event get event => _event;
  Future<void> retryAll() async {
    _connErr = false;
    _isLoading = true;
    notifyListeners();
    try {
      await getAllLevel();
      await getEvent();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  changeLoading(bol) {
    _isLoading = bol;
    notifyListeners();
  }

  Future<bool> createLevel(json) async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    final uri = Uri.parse("$API_URL/level");
    final headers = await vary.getHeaders();
    try {
      final response = await http.post(uri, body: json, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        _msg = data["msg"];
        isSuccess = true;
        await getAllLevel();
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

  Future<bool> editLevel(id, json) async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    final uri = Uri.parse("$API_URL/level/$id");
    final headers = await vary.getHeaders();
    try {
      final response = await http.patch(uri, body: json, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        _msg = data["msg"];
        isSuccess = true;
        await getAllLevel();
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

  Future<bool> dropLevel(id) async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    final uri = Uri.parse("$API_URL/level/$id");
    final headers = await vary.getHeaders();
    try {
      final response = await http.delete(uri, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        _msg = data["msg"];
        isSuccess = true;
        await getAllLevel();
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

  Future<bool> getBoardUser(lvlId) async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    final uri = Uri.parse("$API_URL/getBoardUser/$lvlId");
    final headers = await vary.getHeaders();
    try {
      final response = await http.get(uri, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        _msg = data["msg"];
        var lisy = data["result"] as List;
        _users = lisy.map((e) => User.fromJson(e)).toList();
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

  Future<bool> getEvent() async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    final uri = Uri.parse("$API_URL/event");
    final headers = await vary.getHeaders();
    try {
      final response = await http.get(uri, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        _msg = data["msg"];
        _event = Event.fromJson(data["result"]);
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

  Future<bool> editEvent(json) async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    final uri = Uri.parse("$API_URL/event");
    final headers = await vary.getHeaders();
    try {
      final response = await http.patch(uri, body: json, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        _msg = data["msg"];
        await getEvent();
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

  Future<bool> addUsersToEvent(json) async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    final uri = Uri.parse("$API_URL/addUser");
    final headers = await vary.getHeaders();
    try {
      final response = await http.post(uri, body: json, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        _msg = data["msg"];
        isSuccess = true;
        await getAllLevel();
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

  Future<bool> removeUsersFromEvent(json) async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    final uri = Uri.parse("$API_URL/removeUser");
    final headers = await vary.getHeaders();
    try {
      final response = await http.post(uri, body: json, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        _msg = data["msg"];
        isSuccess = true;
        await getAllLevel();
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

  Future<bool> getAllLevel() async {
    _isLoading = true;
    notifyListeners();
    bool isSuccess = false;
    final uri = Uri.parse("$API_URL/level");
    final headers = await vary.getHeaders();
    try {
      final response = await http.get(uri, headers: headers);
      final data = jsonDecode(response.body);
      if (data["con"]) {
        _msg = data["msg"];
        var lisy = data["result"] as List;
        _levels = lisy.map((e) => Level.fromJson(e)).toList();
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
}
