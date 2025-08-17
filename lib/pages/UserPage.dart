import 'package:flutter/material.dart';
import 'package:voting_admin/helpers/PaginationControl.dart';
import 'package:voting_admin/helpers/Sidebar.dart';
import 'package:voting_admin/helpers/TrianglePainter.dart';
import 'package:voting_admin/utils/Consts.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  var _formKey = GlobalKey<FormState>();

  int _currentPage = 1;
  final int _totalPages = 10;
  @override
  Widget build(BuildContext context) {
    var mSize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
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
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _makeNav(mSize),
          SizedBox(height: 10),

          // Header Row
          _makeTable(mSize),
          SizedBox(height: 10),

          PaginationControls(
            currentPage: _currentPage,
            totalPages: _totalPages,
            onPageChanged: _handlePageChange,
          ),
        ],
      ),
    );
  }

  void _handlePageChange(int newPage) {
    setState(() {
      _currentPage = newPage;
    });
  }

  _makeNav(mSize) {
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

  _makeTable(Size mSize) {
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
              _buildDataRow([
                "1",
                "Chang'e",
                "aasd@gmail.com",
                "BOARD",
                "edit/delete",
              ]),
              _buildDataRow([
                "2",
                "Chou",
                "asdfdasf@gmail.com",
                "BOARD",
                "edit/delete",
              ]),
              _buildDataRow([
                "3",
                "Phasha",
                "phasha@gmail.com",
                "NORMAL",
                "edit/delete",
              ]),
              _buildDataRow([
                "4",
                "Franco",
                "franco@gmail.com",
                "NORMAL",
                "edit/delete",
              ]),
              _buildDataRow([
                "5",
                "Franco",
                "franco@gmail.com",
                "NORMAL",
                "edit/delete",
              ]),
              _buildDataRow([
                "6",
                "Franco",
                "franco@gmail.com",
                "NORMAL",
                "edit/delete",
              ]),
              _buildDataRow([
                "7",
                "Franco",
                "franco@gmail.com",
                "NORMAL",
                "edit/delete",
              ]),
              _buildDataRow([
                "8",
                "Franco",
                "franco@gmail.com",
                "NORMAL",
                "edit/delete",
              ]),
              _buildDataRow([
                "9",
                "Franco",
                "franco@gmail.com",
                "NORMAL",
                "edit/delete",
              ]),
              _buildDataRow([
                "10",
                "Franco",
                "franco@gmail.com",
                "NORMAL",
                "edit/delete",
              ]),
              _buildDataRow([
                "11",
                "Franco",
                "franco@gmail.com",
                "NORMAL",
                "edit/delete",
              ]),
              _buildDataRow([
                "12",
                "Franco",
                "franco@gmail.com",
                "NORMAL",
                "edit/delete",
              ]),
              _buildDataRow([
                "13",
                "Franco",
                "franco@gmail.com",
                "NORMAL",
                "edit/delete",
              ]),
              _buildDataRow([
                "14",
                "Franco",
                "franco@gmail.com",
                "NORMAL",
                "edit/delete",
              ]),
              _buildDataRow([
                "15",
                "Franco",
                "franco@gmail.com",
                "NORMAL",
                "edit/delete",
              ]),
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

  TableRow _buildDataRow(List<String> values) {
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
                    _makeEditForm(context);
                  },
                  icon: Icon(Icons.edit, size: 20, color: Colors.orange),
                ),
                SizedBox(width: 10),
                IconButton(
                  onPressed: () {
                    _showDeleteDialog(context);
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

  void _makeCreateForm(BuildContext context) {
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
                      keyboardType: TextInputType.text,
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
              onPressed: () {},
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

  void _makeEditForm(BuildContext context) {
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
                      keyboardType: TextInputType.text,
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
