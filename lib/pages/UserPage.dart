import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:voting_admin/helpers/ConnectionErrorWidget.dart';
import 'package:voting_admin/helpers/PaginationControl.dart';
import 'package:voting_admin/helpers/Sidebar.dart';
import 'package:voting_admin/helpers/TrianglePainter.dart';
import 'package:voting_admin/providers/UserProvider.dart';
import 'package:voting_admin/utils/Component.dart';
import 'package:voting_admin/utils/Consts.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  var _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<Userprovider>().getPagiUser();
    });
  }

  @override
  Widget build(BuildContext context) {
    Userprovider userprovider = Provider.of<Userprovider>(context);
    var mSize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          child: userprovider.connErr
              ? (userprovider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ConnectionErrorWidget(
                        errorMessage:
                            "Connection error! Please check your internet",
                        onRetry: () async {
                          // single, reliable entry-point
                          await userprovider.retryAll();
                        },
                      ))
              : userprovider.isLoading
              ? Component.showLoading()
              : Stack(
                  children: [
                    CustomPaint(painter: Trianglepainter(mSize)),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Sidebar.makeSidebar(context, mSize, 2),
                        _makeRightContent(mSize, userprovider),
                      ],
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  _makeRightContent(mSize, userprovider) {
    return Padding(
      padding: const EdgeInsets.only(left: 80),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _makeNav(mSize, userprovider),
          SizedBox(height: 10),

          // Header Row
          _makeTable(mSize, userprovider),
          SizedBox(height: 10),

          PaginationControls(
            currentPage: context.watch<Userprovider>().currPage,
            totalPages: context.watch<Userprovider>().totalPages,
            onPageChanged: (page) {
              context.read<Userprovider>().changeCurrPage(page);
              context.read<Userprovider>().getPagiUser();
            },
          ),
        ],
      ),
    );
  }

  _makeNav(mSize, userprovider) {
    var _searchController = TextEditingController();
    return Padding(
      padding: const EdgeInsets.only(left: 5, top: 30),
      child: Container(
        width: (mSize.width / 4) * 2.5,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "User Management",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                fontFamily: "Title",
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0f172a), Color(0xFF1e293b)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black38,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: SizedBox(
                width: 200,
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          hintText: "Search...",
                          hintStyle: TextStyle(color: Colors.white54),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        backgroundColor: Colors.blueAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 6,
                      ),
                      onPressed: () async {
                        await userprovider.searchUser(_searchController.text);
                      },
                      child: const Icon(Icons.search, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {
                _makeCreateForm(context, userprovider);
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

  _makeTable(Size mSize, userprovider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 50),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Container(
          width: (mSize.width / 4) * 2.5,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Table(
            border: TableBorder.all(
              color: Color(0xff66ffcc),
              width: 2,
              borderRadius: BorderRadius.circular(10),
            ),
            columnWidths: const {
              0: FlexColumnWidth(1), // No
              1: FlexColumnWidth(2), // Name
              2: FlexColumnWidth(2), // email
              3: FlexColumnWidth(2), // email
              4: FlexColumnWidth(2), // Action
            },
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            children: [
              _buildHeaderRow(["No.", "Name", "Email", "Role", "Actions"]),
              ...userprovider.users.asMap().entries.map((entry) {
                final index = entry.key + 1;
                final user = entry.value;
                return _buildDataRow(
                  [
                    index.toString(),
                    user.name,
                    user.email,
                    user.role,
                    "edit/delete",
                  ],
                  user.name,
                  user.email,
                  user.role,
                  user.id,
                  userprovider,
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  TableRow _buildHeaderRow(List<String> titles) {
    return TableRow(
      decoration: const BoxDecoration(color: Color(0xff66ffcc)),
      children: titles
          .map(
            (title) => Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  fontFamily: "AbeeZee",
                ),
                textAlign: TextAlign.center,
              ),
            ),
          )
          .toList(),
    );
  }

  TableRow _buildDataRow(
    List<String> values,
    String name,
    String email,
    String role,
    String id,
    userprovider,
  ) {
    return TableRow(
      decoration: const BoxDecoration(color: Color(0xffffffff)),
      children: values.asMap().entries.map((entry) {
        final index = entry.key;
        final value = entry.value;

        if (index == 4) {
          // Check for the 'Actions' column
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    _makeEditForm(context, name, email, role, id, userprovider);
                  },
                  icon: Icon(Icons.edit, size: 20, color: Colors.orange),
                ),
                SizedBox(width: 10),
                IconButton(
                  onPressed: () {
                    _showDeleteDialog(context, id, userprovider);
                  },
                  icon: Icon(Icons.delete, size: 20, color: Colors.red),
                ),
              ],
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(10),
          child: Text(
            value,
            style: const TextStyle(fontSize: 14),
            overflow: TextOverflow.ellipsis,
            textAlign: index == 1 || index == 2
                ? TextAlign.start
                : TextAlign.center,
          ),
        );
      }).toList(),
    );
  }

  void _makeCreateForm(BuildContext context, userprovider) {
    var _nameController = TextEditingController();
    var _emailController = TextEditingController();
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text("Ceate User"),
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
                      keyboardType: TextInputType.text,
                      onChanged: (value) => userprovider.changeName(value),
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.person, size: 20),
                        label: Text("Name"),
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
                    SizedBox(height: 10),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      onChanged: (value) => userprovider.changeEmail(value),
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.email, size: 20),

                        label: Text("email"),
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
                    SizedBox(height: 10),
                    DropdownButtonFormField<String>(
                      value: userprovider.role,
                      decoration: InputDecoration(
                        label: const Text("Select Role"),
                        labelStyle: TextStyle(
                          color: NORMAL_COLOR,
                          fontSize: 14.0,
                        ),
                        enabledBorder: _getBorder(),
                        focusedBorder: _getFocusBorder(),
                        errorBorder: _getErrBorder(),
                        focusedErrorBorder: _getFocusErrFBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: "NORMAL",
                          child: Text("Normal user"),
                        ),
                        DropdownMenuItem(
                          value: "BOARD_MEMBER",
                          child: Text("Board member"),
                        ),
                        DropdownMenuItem(
                          value: "SPECIAL",
                          child: Text("Special user"),
                        ),
                      ],
                      onChanged: (value) {
                        userprovider.changeRole(value);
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
              child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () async {
                bool success = await userprovider.register();
                if (success) {
                  Component.successToast(context, userprovider.msg);
                } else {
                  Component.errorToast(context, userprovider.error);
                }
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text("Save", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _makeEditForm(
    BuildContext context,
    String name,
    String email,
    String role,
    String id,
    userprovider,
  ) {
    var _nameController = TextEditingController();
    var _emailController = TextEditingController();
    var _roleController = TextEditingController();
    _nameController.text = name;
    _emailController.text = email;
    _roleController.text = role;

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text("Edit User"),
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
                      keyboardType: TextInputType.text,
                      onChanged: (value) => userprovider.changeName(value),
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.person, size: 20),
                        label: Text("Name"),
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
                    SizedBox(height: 10),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      onChanged: (value) => userprovider.changeEmail(value),
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.email, size: 20),

                        label: Text("email"),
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
                    SizedBox(height: 10),

                    DropdownButtonFormField<String>(
                      value: role,
                      decoration: InputDecoration(
                        label: const Text("Select Role"),
                        labelStyle: TextStyle(
                          color: NORMAL_COLOR,
                          fontSize: 14.0,
                        ),
                        enabledBorder: _getBorder(),
                        focusedBorder: _getFocusBorder(),
                        errorBorder: _getErrBorder(),
                        focusedErrorBorder: _getFocusErrFBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: "NORMAL",
                          child: Text("Normal user"),
                        ),
                        DropdownMenuItem(
                          value: "BOARD_MEMBER",
                          child: Text("Board member"),
                        ),
                        DropdownMenuItem(
                          value: "SPECIAL",
                          child: Text("Special user"),
                        ),
                      ],
                      onChanged: (value) {
                        _roleController.text = value!;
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
                Navigator.of(context).pop(); // dismiss dialog
              },
              child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () async {
                String json = jsonEncode({
                  "id": id,
                  "name": _nameController.text,
                  "email": _emailController.text,
                  "role": _roleController.text,
                });
                bool success = await userprovider.update(json);
                if (success) {
                  Component.successToast(context, userprovider.msg);
                } else {
                  Component.errorToast(context, userprovider.error);
                }
                Navigator.of(context).pop();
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
  }

  void _showDeleteDialog(BuildContext context, String id, userprovider) {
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
                bool success = await userprovider.drop(id);
                if (success) {
                  Component.successToast(context, userprovider.msg);
                } else {
                  Component.errorToast(context, userprovider.error);
                }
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
