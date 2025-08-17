import 'package:flutter/material.dart';
import 'package:voting_admin/helpers/Sidebar.dart';
import 'package:voting_admin/helpers/TrianglePainter.dart';

class ScorePage extends StatefulWidget {
  const ScorePage({super.key});

  @override
  State<ScorePage> createState() => _ScorePageState();
}

class _ScorePageState extends State<ScorePage> {
  @override
  Widget build(BuildContext context) {
    var mSize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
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
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _makeNav(mSize),
        SizedBox(height: 20),

        // Header Row
        _makeTable(mSize),
      ],
    );
  }

  _makeNav(mSize) {
    return Padding(
      padding: const EdgeInsets.only(left: 5, top: 80),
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
              icon: const Icon(Icons.refresh, size: 20),
              label: const Text("Refresh"),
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
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: (mSize.width / 4) * 3,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Table(
            border: TableBorder.all(
              color: Colors.blue,
              width: 2,
              borderRadius: BorderRadius.circular(10),
            ),
            columnWidths: const {
              0: FlexColumnWidth(1.5), // Team Code
              1: FlexColumnWidth(2.5), // Team Name
              2: FlexColumnWidth(3), // Project Title
              3: FlexColumnWidth(1), // Votes
              4: FlexColumnWidth(1), // Marks
              5: FlexColumnWidth(1), // Total
            },
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            children: [
              _buildHeaderRow([
                "Team Code",
                "Team Name",
                "Project Title",
                "Votes",
                "Marks",
                "Total",
              ]),
              _buildDataRow([
                "JrCS-01",
                "Alpha guys",
                "OJT management",
                "15",
                "80",
                "75",
              ]),
              _buildDataRow([
                "JrCS-02",
                "Beta crew",
                "Smart Voting",
                "20",
                "85",
                "105",
              ]),
              _buildDataRow([
                "JrCS-03",
                "Gamma squad",
                "E-Library",
                "18",
                "90",
                "108",
              ]),
              _buildDataRow([
                "JrCS-04",
                "Delta team",
                "AI Chatbot",
                "25",
                "88",
                "113",
              ]),
              _buildDataRow([
                "JrCS-04",
                "Delta team",
                "AI Chatbot",
                "25",
                "88",
                "113",
              ]),
              _buildDataRow([
                "JrCS-04",
                "Delta team",
                "AI Chatbot",
                "25",
                "88",
                "113",
              ]),
            ],
          ),
        ),
      ),
    );
  }

  TableRow _buildHeaderRow(List<String> titles) {
    return TableRow(
      decoration: const BoxDecoration(color: Colors.blue),
      children: titles
          .map(
            (title) => Padding(
              padding: const EdgeInsets.all(17),
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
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
      decoration: const BoxDecoration(color: Color(0xffccfff5)),
      children: values.asMap().entries.map((entry) {
        final index = entry.key;
        final value = entry.value;
        return Padding(
          padding: const EdgeInsets.all(15),
          child: Text(
            value,
            style: const TextStyle(fontSize: 16),
            overflow: TextOverflow.ellipsis,
            textAlign: index == 1 || index == 2
                ? TextAlign.start
                : TextAlign.center,
          ),
        );
      }).toList(),
    );
  }
}
