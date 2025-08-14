import 'package:flutter/material.dart';
import 'package:voting_admin/helpers/TrianglePainter.dart';
import 'package:voting_admin/utils/Consts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Map<String, String>> data = List.generate(10, (index) {
    return {
      "name": "Software Analysis....",
      "rollNo": "Computer Science",
      "year": "John Doe",
      "entryTime": "198.168.26",
      "exitTime": "54",
      "remark": "20",
    };
  });
  @override
  Widget build(BuildContext context) {
    var mSize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Stack(
            children: [
              CustomPaint(painter: Trianglepainter(mSize)),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      Container(
                        width: mSize.width / 6,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(height: 20),
                            Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle, // makes it circular
                                image: DecorationImage(
                                  image: AssetImage("assets/images/logo.png"),
                                  fit: BoxFit.cover,
                                ),
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ), // optional border
                              ),
                            ),
                            SizedBox(height: 20),

                            Text(
                              "Online Voting",
                              style: TextStyle(
                                color: PRIMARY_COLOR,
                                fontSize: 30,
                                fontFamily: "Abeal",
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "System",
                              style: TextStyle(
                                color: PRIMARY_COLOR,
                                fontSize: 30,
                                fontFamily: "Abeal",
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 20),
                            Container(
                              width: mSize.width / 7,
                              height: 1,
                              color: PRIMARY_COLOR,
                            ),
                          ],
                        ),
                      ),

                      Container(
                        width: mSize.width / 6,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 8.0,
                            horizontal: 20.0,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "MANAGEMENT",
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  color: GREY_COLOR,
                                  fontSize: 15,
                                  fontFamily: "Abeal",
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 5),
                              _makeItem("Event & Level", true),
                              _makeItem("Contestant", false),
                              _makeItem("User", false),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Container(
                        width: mSize.width / 7,
                        height: 1,
                        color: PRIMARY_COLOR,
                      ),
                      Container(
                        width: mSize.width / 6,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 8.0,
                            horizontal: 20.0,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "SCOREBOARD",
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  color: GREY_COLOR,
                                  fontSize: 15,
                                  fontFamily: "Abeal",
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 5),
                              _makeItem("JrCS", false),
                              _makeItem("JrCT", false),
                              _makeItem("SrCS", false),
                              _makeItem("SrCT", false),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 80),
                      Container(
                        width: mSize.width / 7,
                        height: 1,
                        color: PRIMARY_COLOR,
                      ),
                      Container(
                        width: mSize.width / 6.5,
                        margin: const EdgeInsets.all(4),

                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 8.0,
                            horizontal: 10.0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.account_circle,
                                        size: 30.0,
                                        color: PRIMARY_COLOR,
                                      ),

                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8.0,
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "CrackyShine",
                                              textAlign: TextAlign.start,
                                              style: TextStyle(
                                                color: PRIMARY_COLOR,
                                                fontSize: 18,
                                                fontFamily: "Abeal",
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              "crackyshine@gmail.com",
                                              textAlign: TextAlign.start,
                                              style: TextStyle(
                                                color: GREY_COLOR,
                                                fontSize: 11,
                                                fontFamily: "ABeeZee",
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              MouseRegion(
                                cursor: SystemMouseCursors.click,
                                child: GestureDetector(
                                  onTap: () {},
                                  child: Icon(
                                    Icons.logout,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  _makeRightContent(mSize),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  _makeItem(title, isActive) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {},
        child: Container(
          width: 200,
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: GREEN_ACCENT_COLOR,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 5.0),
            child: Row(
              children: [
                Container(
                  width: 5,
                  height: 30,

                  decoration: BoxDecoration(
                    color: isActive ? GREEN_LIGHT_COLOR : Colors.transparent,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(3),
                      bottomRight: Radius.circular(3),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Text(
                  title,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    color: isActive ? PRIMARY_COLOR : GREY_COLOR,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _makeRightContent(mSize) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _makeNav(mSize),
        const SizedBox(height: 12),

        // Header Row
        // _makeTableHeader(mSize),
        Expanded(
          child: ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final item = data[index];
              return Container(
                color: Colors.amber,
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
                child: Row(
                  children: [
                    _DataCell(item["name"]!),
                    _DataCell(item["rollNo"]!),
                    _DataCell(item["year"]!),
                    _DataCell(item["entryTime"]!),
                    _DataCell(item["exitTime"]!),
                    _DataCell(item["remark"]!),
                    Expanded(
                      flex: 1,
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.edit, size: 16),
                        label: const Text("Add Remark"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.blue,
                          side: const BorderSide(color: Colors.blue),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                          textStyle: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  _makeNav(mSize) {
    return Padding(
      padding: const EdgeInsets.only(left: 50, top: 40),
      child: Container(
        width: (mSize.width / 4) * 3,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "JrCS Scoreboard",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                fontFamily: "Title",
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add, size: 18),
              label: const Text("Create"),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                backgroundColor: Color(0xff006600),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                textStyle: const TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  } // Header cell widget

  _makeTableHeader(mSize) {
    Padding(
      padding: const EdgeInsets.only(left: 50, top: 10),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
          ),
        ),
        width: (mSize.width / 4) * 3,

        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _HeaderCell("Team Code"),
            _HeaderCell("Team Name"),
            _HeaderCell("Project Title"),
            _HeaderCell("Votes"),
            _HeaderCell("Marks"),
            _HeaderCell("Total"),
          ],
        ),
      ),
    );
  }

  _makeTableData(mSize) {
    Padding(
      padding: const EdgeInsets.only(left: 50, top: 10),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
          ),
        ),
        width: (mSize.width / 4) * 3,

        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _DataCell("asdf Code"),
            _DataCell("asdf Name"),
            _DataCell("asdf Title"),
            _DataCell("asdf"),
            _DataCell("Marks"),
            _DataCell("Total"),
          ],
        ),
      ),
    );
  }

  _HeaderCell(title) {
    return Container(
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14,
          fontFamily: "AbeeZee",
        ),
      ),
    );
  }

  _DataCell(text) {
    return Container(
      child: Text(
        text,
        style: const TextStyle(fontSize: 14),
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
