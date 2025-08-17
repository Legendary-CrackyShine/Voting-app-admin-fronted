import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart'
    as picker;
import 'package:voting_admin/helpers/Sidebar.dart';
import 'package:voting_admin/helpers/TrianglePainter.dart';
import 'package:voting_admin/utils/Consts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var mSize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Color(0xffb3f0ff),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Stack(
            children: [
              CustomPaint(painter: Trianglepainter(mSize)),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Sidebar.makeSidebar(context, mSize),
                  _makeRightContent(mSize),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  _makeRightContent(mSize) {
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
                _makeEventCard(),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 50),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _makeLevelNav(mSize),
                SizedBox(height: 10),
                _makeLevelCard(),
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
            ElevatedButton.icon(
              onPressed: () {
                _makeCreateForm(context);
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

  _makeLevelNav(mSize) {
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
                _makeCreateLevelForm(context);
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

  _makeEventCard() {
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
                          "0.7",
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
                          "0.3",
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
                          "04-09-2025 09:00 AM",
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
                          "04-09-2025 03:00 PM",
                          style: const TextStyle(
                            fontSize: 16,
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
                      _makeEditForm(context);
                    },
                    child: Text("Edit", style: TextStyle(color: Colors.black)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orangeAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  SizedBox(width: 100),

                  TextButton(
                    onPressed: () {
                      _showDeleteDialog(context);
                    },
                    child: Text(
                      "Delete",
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade600,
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

  _makeLevelCard() {
    return Container(
      width: 400,
      child: ListView(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        children: List.generate(
          5, // generate 5 ExpansionTiles
          (tileIndex) => ExpansionTile(
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "JrCS ${tileIndex + 1}",
                  style: TextStyle(
                    fontFamily: "Title",
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        _addUserForm(context);
                      },
                      icon: Icon(Icons.add, color: Colors.green),
                    ),
                    IconButton(
                      onPressed: () {
                        _makeEditLevelForm(context);
                      },
                      icon: Icon(Icons.edit, color: Colors.blue),
                    ),
                    IconButton(
                      onPressed: () {
                        _showDeleteDialog(context);
                      },
                      icon: Icon(Icons.delete, color: Colors.red),
                    ),
                  ],
                ),
              ],
            ),
            children: List.generate(
              3,
              (index) => Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: _buildUser(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  _buildUser() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text("Shine Wai Oo"),
        Text("shinewai23435@gmail.com"),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.remove, color: Colors.red),
        ),
      ],
    );
  }

  void _makeCreateForm(BuildContext context) {
    var _boardWeightController = TextEditingController();
    var _userWeightController = TextEditingController();
    DateTime? _startTime;
    DateTime? _endTime;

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
              title: const Text("Create Event"),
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
                          keyboardType: TextInputType.number,
                          maxLength: 4,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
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
                          keyboardType: TextInputType.number,
                          maxLength: 4,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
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
                  onPressed: () {
                    print("Board: ${_boardWeightController.text}");
                    print("User: ${_userWeightController.text}");
                    print("Start Time: $_startTime");
                    print("End Time: $_endTime");
                    Navigator.of(context).pop();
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

  void _makeEditForm(BuildContext context) {
    var _boardWeightController = TextEditingController();
    var _userWeightController = TextEditingController();
    DateTime? _startTime;
    DateTime? _endTime;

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
                          keyboardType: TextInputType.number,
                          maxLength: 4,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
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
                          keyboardType: TextInputType.number,
                          maxLength: 4,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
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
                  onPressed: () {
                    print("Board: ${_boardWeightController.text}");
                    print("User: ${_userWeightController.text}");
                    print("Start Time: $_startTime");
                    print("End Time: $_endTime");
                    Navigator.of(context).pop();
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

  void _makeCreateLevelForm(BuildContext context) {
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
                  onPressed: () {},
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

  void _addUserForm(BuildContext context) {
    final List<String> options = ["Beginner", "Intermediate", "Advanced"];
    final Set<String> selectedOptions = {}; // stores selected items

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
                        ...options.map((option) {
                          return CheckboxListTile(
                            title: Text(option),
                            value: selectedOptions.contains(option),
                            controlAffinity: ListTileControlAffinity.leading,
                            onChanged: (value) {
                              setState(() {
                                if (value == true) {
                                  selectedOptions.add(option);
                                } else {
                                  selectedOptions.remove(option);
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
                  onPressed: () {},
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

  void _makeEditLevelForm(BuildContext context) {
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
                  onPressed: () {},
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

  void _showDeleteDialog(BuildContext context) {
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
              onPressed: () {
                // handle logout logic here
                Navigator.of(context).pop();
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
