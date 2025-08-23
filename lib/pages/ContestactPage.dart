import 'dart:convert';
import 'dart:io';

import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:voting_admin/helpers/ConnectionErrorWidget.dart';
import 'package:voting_admin/helpers/Sidebar.dart';
import 'package:voting_admin/helpers/TrianglePainter.dart';
import 'package:voting_admin/models/Contestant.dart';
import 'package:voting_admin/providers/ContestantProvider.dart';
import 'package:voting_admin/providers/EventProvider.dart';
import 'package:voting_admin/utils/Component.dart';
import 'package:voting_admin/utils/Consts.dart';
import 'package:voting_admin/utils/Vary.dart';

class ContestactPage extends StatefulWidget {
  const ContestactPage({super.key});

  @override
  State<ContestactPage> createState() => _ContestactPageState();
}

class _ContestactPageState extends State<ContestactPage> {
  var _formKey = GlobalKey<FormState>();
  late File file;
  bool isFile = false;
  var colors = [
    [Colors.blue.shade700, Color(0xFFD7E1FF), Color(0xFF7C95FF)], // 1
    [Color(0xFF009985), Color(0xFF84FFFF), Color(0xFF26A69A)], // 2
    [Color(0xFFB71C1C), Color(0xFFFFCDD2), Color(0xFFEF5350)], // 3
    [Color(0xFF8B4513), Color(0xFFD2B48C), Color(0xFFF5DEB3)], // 4
    [Color(0xFFf99c06), Color(0xFFFFECB3), Color(0xFFFDD835)], // 5
    [Color(0xff00b38f), Color(0xFFE0F7FA), Color(0xFF80DEEA)], // 6
    [Color(0xFF6A1B9A), Color(0xFFE1BEE7), Color(0xFF9C27B0)], // 7
    [Color(0xFFB39DDB), Color(0xFFEDE7F6), Color(0xFFE1BEE7)], //8
    [Color(0xFFB71C1C), Color(0xFFE57373), Color(0xFFFFCDD2)], // 9
    [Color(0xFFcc7a00), Color(0xFFFFCC80), Color(0xFFFFB74D)], // 10
    [Colors.blue.shade700, Color(0xFFD7E1FF), Color(0xFF7C95FF)], //11
    [Color(0xFF009985), Color(0xFF84FFFF), Color(0xFF26A69A)], // 12
    [Color(0xFFB71C1C), Color(0xFFFFCDD2), Color(0xFFEF5350)], // 13
    [Color(0xFF8B4513), Color(0xFFD2B48C), Color(0xFFF5DEB3)], // 14
    [Color(0xFFf99c06), Color(0xFFFFECB3), Color(0xFFFDD835)], // 15
    [Color(0xff00e6b8), Color(0xFFE0F7FA), Color(0xFF80DEEA)], // 16
  ];
  var teams = [
    ["JrCS-01", "E-Commerce System", "Alpha"],
    ["JrCS-02", "Car Tickets", "Team Liquid"],
    ["JrCS-03", "Hospital System", "Onic PH"],
    ["JrCS-04", "Blood Donation System", "K1NGKONG"],
    ["JrCS-05", "Social Medai", "Yangon Galacticos"],
    ["JrCS-06", "E-Library System", "Falcon"],
    ["JrCS-07", "AI Robot System", "Mythic Seal"],
    ["JrCS-08", "Online Leaning System", "Shadow Coder"],
    ["JrCS-08", "Online Leaning System", "Shadow Coder"],
    ["JrCS-08", "Online Leaning System", "Shadow Coder"],
    ["JrCS-08", "Online Leaning System", "Shadow Coder"],
    ["JrCS-08", "Online Leaning System", "Shadow Coder"],
  ];
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<Eventprovider>().getAllLevel();
    });
  }

  @override
  Widget build(BuildContext context) {
    Eventprovider eventprovider = Provider.of<Eventprovider>(context);
    Contestantprovider contprovider = Provider.of<Contestantprovider>(context);
    var mSize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Color(0xffb3ffe6),
      body: SafeArea(
        child: SingleChildScrollView(
          child: contprovider.connErr || eventprovider.connErr
              ? (contprovider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ConnectionErrorWidget(
                        errorMessage:
                            "Connection error! Please check your internet",
                        onRetry: () async {
                          // single, reliable entry-point
                          await eventprovider.retryAll();
                        },
                      ))
              : contprovider.isLoading
              ? Component.showLoading()
              : Stack(
                  children: [
                    CustomPaint(painter: Trianglepainter(mSize)),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Sidebar.makeSidebar(context, mSize, 1),
                        _makeRightContent(mSize, eventprovider, contprovider),
                      ],
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  _makeRightContent(mSize, eventprovider, contprovider) {
    return SizedBox(
      width: (mSize.width / 4) * 3.27,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _makeNav(mSize, eventprovider),
          ...eventprovider.levels.asMap().entries.map((entry) {
            final level = entry.value;
            return _makeContGrid(level.contestant, contprovider, eventprovider);
          }),
        ],
      ),
    );
  }

  _makeContGrid(cont, contprovider, eventprovider) {
    return SizedBox(
      height: 180, // taller for better look
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        itemCount: cont.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final contestant = cont[index];
          return Container(
            width: 300,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
            child: _makeTeam(
              contprovider,
              contestant.id,
              contestant.code,
              contestant.title,
              contestant.name,
              colors[index % colors.length][0],
              colors[index % colors.length][1],
              colors[index % colors.length][2],
              eventprovider,
            ),
          );
        },
      ),
    );
  }

  _makeTeam(
    contprovider,
    id,
    code,
    title,
    name,
    badgeColor,
    startColor,
    endColor,
    eventprovider,
  ) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [startColor, endColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.only(top: 16, left: 16, right: 16, bottom: 3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildBadge(code, badgeColor),
                      Text(
                        "TEAM - " + name,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Task title
                  Text(
                    "TITLE - " + title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),

            // Note
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () async {
                    await contprovider.getCont(id);
                    _makeDetailBox(context, contprovider);
                  },
                  child: Text("Detail", style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    await contprovider.getCont(id);
                    _makeEditForm(context, contprovider, eventprovider);
                  },
                  child: Text("Edit", style: TextStyle(color: Colors.black)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orangeAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    _showDeleteDialog(context, id, contprovider, eventprovider);
                  },
                  child: Text("Delete", style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade600,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 13),
          ],
        ),
      ),
    );
  }

  _makeNav(mSize, eventprovider) {
    return Padding(
      padding: const EdgeInsets.only(left: 5, top: 20),
      child: Container(
        width: (mSize.width / 4) * 3,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Contestant Management",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                fontFamily: "Title",
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {
                _makeCreateForm(context, eventprovider);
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

  _makeSlide(List<String> images) {
    return CarouselSlider(
      items: images.map<Widget>((image) {
        return Builder(
          builder: (BuildContext context) {
            return Container(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(image),
              ),
            );
          },
        );
      }).toList(), // now it's List<Widget>
      options: CarouselOptions(
        height: 180,
        aspectRatio: 16 / 9,
        viewportFraction: 0.6,
        initialPage: 0,
        enableInfiniteScroll: true,
        reverse: false,
        autoPlay: true,
        autoPlayInterval: Duration(seconds: 3),
        autoPlayAnimationDuration: Duration(milliseconds: 800),
        autoPlayCurve: Curves.fastOutSlowIn,
        enlargeCenterPage: true,
        enlargeFactor: 0.2,
        scrollDirection: Axis.horizontal,
      ),
    );
  }

  _buildBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 15, color: Colors.white),
      ),
    );
  }

  _makeModalBody(contprovider) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      contprovider.cont.name,
                      style: TextStyle(
                        fontFamily: 'ABeeZee',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    _buildBadge(contprovider.cont.code, Color(0xff33ff77)),
                  ],
                ),
              ],
            ),
          ),

          // Title with red line
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Row(
              children: [
                Container(
                  width: 5,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Color(0xff33ff77),
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                  ),
                ),
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: SelectableText.rich(
                      TextSpan(
                        text: contprovider.cont.title,
                        style: TextStyle(
                          fontFamily: 'Title',
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // objective
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    "ရည်ရွယ်ချက်များ",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Padauk',
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                ...contprovider.cont.objective.asMap().entries.map((entry) {
                  final obj = entry.value;
                  return _makeObjText(obj);
                }),

                SizedBox(height: 30),
              ],
            ),
          ),
          SizedBox(height: 20),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text(
                  "အကြောင်းအရာများ",
                  style: TextStyle(
                    fontFamily: 'Padauk',
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                SizedBox(height: 10),
                _makePataText(contprovider.cont.desc),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _makeObjText(String text) {
    return RichText(
      textAlign: TextAlign.start,
      text: TextSpan(
        style: const TextStyle(color: Colors.black), // needed for RichText
        children: [TextSpan(text: "- " + text)],
      ),
    );
  }

  _makePataText(String text) {
    return RichText(
      textAlign: TextAlign.justify,
      text: TextSpan(
        style: const TextStyle(color: Colors.black), // needed for RichText
        children: [
          const WidgetSpan(child: SizedBox(width: 20)),
          TextSpan(text: text),
        ],
      ),
    );
  }

  void _makeCreateForm(BuildContext context, eventprovider) {
    var _nameController = TextEditingController();
    var _codeController = TextEditingController();
    var _titleController = TextEditingController();
    var _objectiveController = TextEditingController();
    var _descController = TextEditingController();
    String? _selectedOption; // for dropdown value
    var images;
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text("Ceate Contestant"),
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
                        label: Text("Team Name"),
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
                      controller: _codeController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        label: Text("Team Code"),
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
                      controller: _titleController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        label: Text("Project Title"),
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

                    /// Dropdown (SelectBox)
                    DropdownButtonFormField<String>(
                      value: _selectedOption,
                      decoration: InputDecoration(
                        label: const Text("Select Level"),
                        labelStyle: TextStyle(
                          color: NORMAL_COLOR,
                          fontSize: 14.0,
                        ),
                        enabledBorder: _getBorder(),
                        focusedBorder: _getFocusBorder(),
                        errorBorder: _getErrBorder(),
                        focusedErrorBorder: _getFocusErrFBorder(),
                      ),
                      items: [
                        ...eventprovider.levels.asMap().entries.map((entry) {
                          final level = entry.value;
                          return DropdownMenuItem(
                            value: level.id.toString(),
                            child: Text(level.name.toString()),
                          );
                        }),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedOption = value;
                        });
                      },
                      validator: (value) =>
                          value == null ? "Please select an option" : null,
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: _objectiveController,
                      maxLines: 3,
                      minLines: 3,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        label: Text("Objective"),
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
                      controller: _descController,
                      minLines: 3,
                      maxLines: 3,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        label: Text("Description"),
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

                    ElevatedButton.icon(
                      onPressed: () async {
                        ImagePicker picker = new ImagePicker();
                        images = await picker.pickMultiImage();
                      },
                      icon: const Icon(Icons.collections, size: 20),
                      label: Text("Add images"),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        backgroundColor: Colors.greenAccent,
                        foregroundColor: Colors.black,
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
                if (_selectedOption == null || _nameController.text.isEmpty) {
                  Component.errorToast(
                    context,
                    "Please fill all required fields",
                  );
                  return;
                }
                Vary vary = new Vary();
                var token = await vary.getToken();
                final uri = Uri.parse("$API_URL/cont");
                var request = await http.MultipartRequest("POST", uri);
                request.fields["name"] = _nameController.text;
                request.fields["code"] = _codeController.text;
                request.fields["title"] = _titleController.text;
                request.fields["objective"] = _objectiveController.text;
                request.fields["desc"] = _descController.text;
                request.fields["level"] = _selectedOption!;
                if (images != null && images.isNotEmpty) {
                  for (var img in images) {
                    request.files.add(
                      await http.MultipartFile.fromPath("files", img.path),
                    );
                  }
                }
                request.headers["authorization"] = "Bearer $token";
                var response = await request.send();
                var responded = await http.Response.fromStream(response);
                var data = jsonDecode(responded.body);
                if (data["con"]) {
                  await eventprovider.getAllLevel();
                  Component.successToast(
                    context,
                    "Contestant successfully created",
                  );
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
              child: const Text("Save", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _makeEditForm(BuildContext context, contprovider, eventprovider) {
    var _nameController = TextEditingController();
    var _codeController = TextEditingController();
    var _titleController = TextEditingController();
    var _objectiveController = TextEditingController();
    var _descController = TextEditingController();
    _nameController.text = contprovider.cont.name;
    _codeController.text = contprovider.cont.code;
    _titleController.text = contprovider.cont.title;
    String obj = contprovider.cont.objective.join(',');
    _objectiveController.text = obj;
    _descController.text = contprovider.cont.desc;
    var images;

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text("Edit Contestant"),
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
                        label: Text("Team Name"),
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
                      controller: _codeController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        label: Text("Team Code"),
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
                      controller: _titleController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        label: Text("Project Title"),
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
                      controller: _objectiveController,
                      maxLines: 3,
                      minLines: 3,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        label: Text("Objective"),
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
                      controller: _descController,
                      minLines: 3,
                      maxLines: 3,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        label: Text("Description"),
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

                    ElevatedButton.icon(
                      onPressed: () async {
                        ImagePicker picker = new ImagePicker();
                        images = await picker.pickMultiImage();
                      },
                      icon: const Icon(Icons.collections, size: 20),
                      label: Text("Add images"),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        backgroundColor: Colors.greenAccent,
                        foregroundColor: Colors.black,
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
                if (images == null) {
                  var json = jsonEncode({
                    "id": contprovider.cont.id,
                    "name": _nameController.text,
                    "code": _codeController.text,
                    "title": _titleController.text,
                    "objective": _objectiveController.text,
                    "desc": _descController.text,
                  });
                  bool success = await contprovider.update(json);
                  if (success) {
                    await eventprovider.getAllLevel();
                    Component.successToast(
                      context,
                      "Contestant successfully updated",
                    );
                    Navigator.of(context).pop();
                  } else {
                    Component.errorToast(context, "Contestant edition fail");
                    Navigator.of(context).pop();
                  }
                } else {
                  Vary vary = new Vary();
                  var token = await vary.getToken();
                  final uri = Uri.parse("$API_URL/cont");
                  var request = await http.MultipartRequest("PATCH", uri);
                  request.fields["id"] = contprovider.cont.id;
                  request.fields["name"] = _nameController.text;
                  request.fields["code"] = _codeController.text;
                  request.fields["title"] = _titleController.text;
                  request.fields["objective"] = _objectiveController.text;
                  request.fields["desc"] = _descController.text;
                  if (images != null && images.isNotEmpty) {
                    for (var img in images) {
                      request.files.add(
                        await http.MultipartFile.fromPath("files", img.path),
                      );
                    }
                  }
                  request.headers["authorization"] = "Bearer $token";
                  var response = await request.send();
                  var responded = await http.Response.fromStream(response);
                  var data = jsonDecode(responded.body);
                  if (data["con"]) {
                    await eventprovider.getAllLevel();
                    Component.successToast(
                      context,
                      "Contestant successfully updated",
                    );
                    Navigator.of(context).pop();
                  } else {
                    Component.errorToast(context, "Contestant edition fail");
                    Navigator.of(context).pop();
                  }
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
  }

  void _makeDetailBox(BuildContext context, contprovider) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: SizedBox(
            width: 500,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _makeSlide(contprovider.cont.images),
                  _makeModalBody(contprovider),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    id,
    contprovider,
    eventprovider,
  ) {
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
                bool success = await contprovider.drop(id);
                if (success) {
                  await eventprovider.getAllLevel();
                  Component.successToast(context, "Contestant deleted");
                  Navigator.of(context).pop();
                } else {
                  Component.errorToast(context, "Contestant deletion fail");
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
