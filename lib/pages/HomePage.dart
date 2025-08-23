import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart'
    as picker;
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:voting_admin/helpers/ConnectionErrorWidget.dart';
import 'package:voting_admin/helpers/Sidebar.dart';
import 'package:voting_admin/helpers/TrianglePainter.dart';
import 'package:voting_admin/providers/EventProvider.dart';
import 'package:voting_admin/providers/UserProvider.dart';
import 'package:voting_admin/utils/Component.dart';
import 'package:voting_admin/utils/Consts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var _formKey = GlobalKey<FormState>();

  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<Eventprovider>().getAllLevel();
      context.read<Eventprovider>().getEvent();
    });
  }

  @override
  Widget build(BuildContext context) {
    var mSize = MediaQuery.of(context).size;
    Eventprovider eventprovider = Provider.of<Eventprovider>(context);
    return Scaffold(
      backgroundColor: Color(0xffb3f0ff),
      body: SafeArea(
        child: SingleChildScrollView(
          child: eventprovider.connErr
              ? (eventprovider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ConnectionErrorWidget(
                        errorMessage:
                            "Connection error! Please check your internet",
                        onRetry: () async {
                          await eventprovider.retryAll();
                        },
                      ))
              : eventprovider.isLoading
              ? Component.showLoading()
              : Stack(
                  children: [
                    CustomPaint(painter: Trianglepainter(mSize)),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Sidebar.makeSidebar(context, mSize, 0),
                        _makeRightContent(mSize, eventprovider),
                      ],
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  _makeRightContent(mSize, eventprovider) {
    return Padding(
      padding: const EdgeInsets.only(left: 80),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: (mSize.width / 3.6),
            child: Column(
              children: [
                _makeEventNav(mSize),
                SizedBox(height: 10),
                _makeEventCard(eventprovider),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 50),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _makeLevelNav(mSize, eventprovider),
                SizedBox(height: 10),
                _makeLevelCard(eventprovider),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _makeEventNav(mSize) {
    return Padding(
      padding: const EdgeInsets.only(left: 5, top: 30),
      child: Container(
        // width: (mSize.width / 4) * 2.5,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Event Management",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                fontFamily: "Title",
              ),
            ),
          ],
        ),
      ),
    );
  } // Header cell widget

  _makeLevelNav(mSize, eventprovider) {
    return Padding(
      padding: const EdgeInsets.only(left: 5, top: 30),
      child: Container(
        width: (mSize.width / 2.5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Level Management",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                fontFamily: "Title",
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {
                _makeCreateLevelForm(context, eventprovider);
              },
              icon: const Icon(Icons.add, size: 20),
              label: const Text("Create"),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 18,
                ),
                textStyle: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  } // Header cell widget

  _makeEventCard(eventprovider) {
    DateFormat formatter = DateFormat("yyyy-MM-dd hh:mm:ss a");

    String formattedStart = formatter.format(eventprovider.event.start_at);
    String formattedEnd = formatter.format(eventprovider.event.end_at);
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [Color(0xffccffee), Color(0xffb3f0ff)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.only(top: 16, left: 16, right: 16, bottom: 3),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Board Weight",
                        style: TextStyle(
                          fontFamily: "English",
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 15),
                      Text(
                        "User Weight",
                        style: TextStyle(
                          fontFamily: "English",
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 15),
                      Text(
                        "Start Time",
                        style: TextStyle(
                          fontFamily: "English",
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 15),
                      Text(
                        "End Time",
                        style: TextStyle(
                          fontFamily: "English",
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 20),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.greenAccent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          eventprovider.event.board_weight.toString(),
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 15),

                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 20),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.greenAccent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          eventprovider.event.user_weight.toString(),
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 15),

                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 20),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.greenAccent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          formattedStart,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 15),

                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 20),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.greenAccent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          formattedEnd,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
              child: Row(
                children: [
                  TextButton(
                    onPressed: () {
                      _makeEditForm(context, eventprovider);
                    },
                    child: Text("Edit", style: TextStyle(color: Colors.black)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orangeAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  _makeLevelCard(eventprovider) {
    return Container(
      width: 400,
      child: ListView(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        children: [
          ...eventprovider.levels.asMap().entries.map((entry) {
            final level = entry.value;
            return ExpansionTile(
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    level.name,
                    style: TextStyle(
                      fontFamily: "Title",
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () async {
                          await eventprovider.getBoardUser(level.id);
                          _addUserForm(context, level.id, eventprovider);
                        },
                        icon: Icon(Icons.add, color: Colors.green),
                      ),
                      IconButton(
                        onPressed: () {
                          _makeEditLevelForm(
                            context,
                            eventprovider,
                            level.id,
                            level.name,
                          );
                        },
                        icon: Icon(Icons.edit, color: Colors.blue),
                      ),
                      IconButton(
                        onPressed: () {
                          _showLvlDeleteDialog(
                            context,
                            level.id,
                            eventprovider,
                          );
                        },
                        icon: Icon(Icons.delete, color: Colors.red),
                      ),
                    ],
                  ),
                ],
              ),
              children: [
                ...(level.users ?? []).map(
                  (user) => Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: _buildUser(
                      user.name,
                      user.email,
                      user.id,
                      level.id,
                      eventprovider,
                    ), // pass board.name or other fields you need
                  ),
                ),
              ],
            );
          }).toList(), // 👈 convert map() result into a list
        ],
      ),
    );
  }

  _buildUser(name, email, id, lvlId, eventprovider) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(name),
        Text(email),
        IconButton(
          onPressed: () async {
            final json = jsonEncode({"lvlId": lvlId, "userId": id});
            bool success = await eventprovider.removeUsersFromEvent(json);
            if (success) {
              Component.successToast(context, eventprovider.msg);
            } else {
              Component.errorToast(context, eventprovider.error);
            }
          },
          icon: Icon(Icons.remove, color: Colors.red),
        ),
      ],
    );
  }

  void _makeEditForm(BuildContext context, eventprovider) {
    var _boardWeightController = TextEditingController();
    var _userWeightController = TextEditingController();
    DateTime? _startTime;
    DateTime? _endTime;

    _boardWeightController.text = eventprovider.event.board_weight.toString();
    _userWeightController.text = eventprovider.event.user_weight.toString();
    _startTime = eventprovider.event.start_at;
    _endTime = eventprovider.event.end_at;
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return StatefulBuilder(
          // 👈 Needed to update time values inside dialog
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text("Edit Event"),
              content: SizedBox(
                width: 300,
                child: Form(
                  key: _formKey,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextFormField(
                          controller: _boardWeightController,
                          keyboardType: TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          maxLength: 4,
                          decoration: InputDecoration(
                            label: const Text("Board Weight"),
                            hintText: "0.xx",
                            labelStyle: TextStyle(
                              color: NORMAL_COLOR,
                              fontSize: 14.0,
                            ),
                            enabledBorder: _getBorder(),
                            focusedBorder: _getFocusBorder(),
                            errorBorder: _getErrBorder(),
                            focusedErrorBorder: _getFocusErrFBorder(),
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextFormField(
                          controller: _userWeightController,
                          keyboardType: TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          maxLength: 4,
                          decoration: InputDecoration(
                            label: const Text("User Board"),
                            hintText: "0.xx",
                            labelStyle: TextStyle(
                              color: NORMAL_COLOR,
                              fontSize: 14.0,
                            ),
                            enabledBorder: _getBorder(),
                            focusedBorder: _getFocusBorder(),
                            errorBorder: _getErrBorder(),
                            focusedErrorBorder: _getFocusErrFBorder(),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Start Time Picker
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text("Start Time"),
                          subtitle: Text(
                            _startTime != null
                                ? _startTime.toString()
                                : "Select start time",
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                          trailing: Icon(Icons.access_time, color: Colors.blue),
                          onTap: () {
                            picker.DatePicker.showDateTimePicker(
                              context,
                              showTitleActions: true,
                              onConfirm: (date) {
                                setState(() {
                                  _startTime = date;
                                });
                              },
                              currentTime: DateTime.now(),
                            );
                          },
                        ),
                        const SizedBox(height: 10),

                        // End Time Picker
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text("End Time"),
                          subtitle: Text(
                            _endTime != null
                                ? _endTime.toString()
                                : "Select end time",
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                          trailing: Icon(Icons.access_time, color: Colors.blue),
                          onTap: () {
                            picker.DatePicker.showDateTimePicker(
                              context,
                              showTitleActions: true,
                              onConfirm: (date) {
                                setState(() {
                                  _endTime = date;
                                });
                              },
                              currentTime: DateTime.now(),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text(
                    "Cancel",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final json = jsonEncode({
                      "board_weight": _boardWeightController.text,
                      "user_weight": _userWeightController.text,
                      "start_at": _startTime.toString(),
                      "end_at": _endTime.toString(),
                    });
                    bool success = await eventprovider.editEvent(json);
                    if (success) {
                      Component.successToast(context, eventprovider.msg);
                      Navigator.of(context).pop();
                    } else {
                      Component.errorToast(context, eventprovider.error);
                      Navigator.of(context).pop();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Save",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _makeCreateLevelForm(BuildContext context, eventprovider) {
    var _nameController = TextEditingController();
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text("Create Level"),
              content: SizedBox(
                width: 300,
                child: Form(
                  key: _formKey,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextFormField(
                          controller: _nameController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            label: const Text("Name"),
                            labelStyle: TextStyle(
                              color: NORMAL_COLOR,
                              fontSize: 14.0,
                            ),
                            enabledBorder: _getBorder(),
                            focusedBorder: _getFocusBorder(),
                            errorBorder: _getErrBorder(),
                            focusedErrorBorder: _getFocusErrFBorder(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text(
                    "Cancel",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                ElevatedButton(
                  onPressed: () async {
                    var json = jsonEncode({"name": _nameController.text});
                    bool success = await eventprovider.createLevel(json);
                    if (success) {
                      Component.successToast(context, eventprovider.msg);
                      Navigator.of(context).pop();
                    } else {
                      Component.errorToast(context, eventprovider.error);
                      Navigator.of(context).pop();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Save",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _addUserForm(BuildContext context, lvlId, eventprovider) {
    final Set<String> selectedUserIds = {}; // stores selected items

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text("Add User To JrCS"),
              content: SizedBox(
                width: 300,
                child: Form(
                  key: _formKey,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        /// Multiple Checkboxes
                        ...eventprovider.users.map((user) {
                          return CheckboxListTile(
                            title: Text(user.name), // show name
                            value: selectedUserIds.contains(user.id),
                            controlAffinity: ListTileControlAffinity.leading,
                            onChanged: (value) {
                              setState(() {
                                if (value == true) {
                                  selectedUserIds.add(user.id); // save id
                                } else {
                                  selectedUserIds.remove(user.id);
                                }
                              });
                            },
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text(
                    "Cancel",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final json = jsonEncode({
                      "lvlId": lvlId,
                      "userIds": selectedUserIds.toList(), // List<String>
                    });
                    bool success = await eventprovider.addUsersToEvent(json);
                    if (success) {
                      Component.successToast(context, eventprovider.msg);
                      Navigator.of(context).pop();
                    } else {
                      Component.errorToast(context, eventprovider.error);
                      Navigator.of(context).pop();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Save",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _makeEditLevelForm(BuildContext context, eventprovider, id, name) {
    var _nameController = TextEditingController();
    _nameController.text = name;
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text("Edit Level"),
              content: SizedBox(
                width: 300,
                child: Form(
                  key: _formKey,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextFormField(
                          controller: _nameController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            label: const Text("Name"),
                            labelStyle: TextStyle(
                              color: NORMAL_COLOR,
                              fontSize: 14.0,
                            ),
                            enabledBorder: _getBorder(),
                            focusedBorder: _getFocusBorder(),
                            errorBorder: _getErrBorder(),
                            focusedErrorBorder: _getFocusErrFBorder(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text(
                    "Cancel",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final json = jsonEncode({"name": _nameController.text});
                    bool success = await eventprovider.editLevel(id, json);
                    if (success) {
                      Component.successToast(context, eventprovider.msg);
                      Navigator.of(context).pop();
                    } else {
                      Component.errorToast(context, eventprovider.error);
                      Navigator.of(context).pop();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Update",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showLvlDeleteDialog(BuildContext context, id, eventprovider) {
    showDialog(
      context: context,
      barrierDismissible: true, // tap outside to dismiss
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: const [
              Icon(Icons.delete, color: Colors.red),
              SizedBox(width: 10),
              Text("Delete", style: TextStyle(fontFamily: 'English')),
            ],
          ),
          content: const Text(
            "Are you sure you want to delete?",
            style: TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // dismiss dialog
              },
              child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () async {
                bool success = await eventprovider.dropLevel(id);
                if (success) {
                  Component.successToast(context, eventprovider.msg);
                  Navigator.of(context).pop();
                } else {
                  Component.errorToast(context, eventprovider.error);
                  Navigator.of(context).pop();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text("OK", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  _getBorder() {
    return OutlineInputBorder(
      borderSide: BorderSide(color: NORMAL_COLOR, width: 0.5),
      borderRadius: BorderRadius.all(Radius.circular(10)),
    );
  }

  _getFocusBorder() {
    return OutlineInputBorder(
      borderSide: BorderSide(color: Colors.blue, width: 1),
      borderRadius: BorderRadius.all(Radius.circular(10)),
    );
  }

  _getErrBorder() {
    return OutlineInputBorder(
      borderSide: BorderSide(color: Colors.red, width: 0.5),
      borderRadius: BorderRadius.all(Radius.circular(10)),
    );
  }

  _getFocusErrFBorder() {
    return OutlineInputBorder(
      borderSide: BorderSide(color: Colors.red, width: 1),
      borderRadius: BorderRadius.all(Radius.circular(10)),
    );
  }
}
