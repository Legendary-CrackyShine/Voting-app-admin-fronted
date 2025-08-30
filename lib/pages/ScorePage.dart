import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:voting_admin/helpers/ConnectionErrorWidget.dart';
import 'package:voting_admin/helpers/Sidebar.dart';
import 'package:voting_admin/helpers/TrianglePainter.dart';
import 'package:voting_admin/models/Level.dart';
import 'package:voting_admin/providers/ScoreProvider.dart';
import 'package:voting_admin/utils/Component.dart';

class ScorePage extends StatefulWidget {
  final String id;
  const ScorePage({required this.id, super.key});

  @override
  State<ScorePage> createState() => _ScorePageState();
}

class _ScorePageState extends State<ScorePage> {
  late String currentId;

  @override
  void initState() {
    super.initState();
    currentId = widget.id;
    fetchData(currentId);
  }

  @override
  void didUpdateWidget(covariant ScorePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.id != widget.id) {
      currentId = widget.id;
      fetchData(currentId); //
    }
  }

  void fetchData(String id) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<Scoreprovider>().getScore(widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    var mSize = MediaQuery.of(context).size;
    Scoreprovider scoreprovider = Provider.of<Scoreprovider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: scoreprovider.connErr
              ? (scoreprovider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ConnectionErrorWidget(
                        errorMessage: scoreprovider.error,
                        onRetry: () async {
                          context.go("/home");
                        },
                      ))
              : scoreprovider.isLoading
              ? Component.showLoading()
              : Stack(
                  children: [
                    CustomPaint(painter: Trianglepainter(mSize)),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Sidebar.makeSidebar(context, mSize, 3),
                        _makeRightContent(mSize, scoreprovider),
                      ],
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  _makeRightContent(mSize, scoreprovider) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _makeNav(
          mSize,
          (scoreprovider.votes != null && scoreprovider.votes!.isNotEmpty)
              ? scoreprovider.votes![0].level
              : "No Level",
          scoreprovider,
        ),

        SizedBox(height: 20),

        // Header Row
        _makeTable(mSize, scoreprovider),
      ],
    );
  }

  _makeNav(mSize, String level, scoreprovider) {
    return Padding(
      padding: const EdgeInsets.only(left: 5, top: 80),
      child: Container(
        width: (mSize.width / 4) * 3,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "$level Scoreboard",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                fontFamily: "Title",
              ),
            ),
            ElevatedButton.icon(
              onPressed: () async {
                if (scoreprovider.votes != null &&
                    scoreprovider.votes!.isNotEmpty) {
                  bool success = await scoreprovider.getScore(
                    scoreprovider.votes![0].levelId,
                  );
                  if (success) {
                    Component.successToast(context, "reloaded");
                  } else {
                    Component.errorToast(context, "reload fail!");
                  }
                } else {
                  Component.errorToast(context, "No level to reload!");
                }
              },
              icon: const Icon(Icons.loop, size: 20),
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

  _makeTable(Size mSize, scoreprovider) {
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
              1: FlexColumnWidth(1.5), // Team Code
              2: FlexColumnWidth(2.5), // Team Name
              3: FlexColumnWidth(3), // Project Title
              4: FlexColumnWidth(1), // Votes
              5: FlexColumnWidth(1), // Marks
              6: FlexColumnWidth(1), // Total
            },
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            children: [
              _buildHeaderRow([
                "Rank",
                "Team Code",
                "Team Name",
                "Project Title",
                "Votes",
                "Marks",
                "Total",
              ]),
              if (scoreprovider.votes != null &&
                  scoreprovider.votes!.isNotEmpty)
                ...scoreprovider.votes!.asMap().entries.map((entry) {
                  final index = entry.key;
                  final cont = entry.value;
                  String rankText;
                  switch (index) {
                    case 0:
                      rankText = "🥇 1st";
                      break;
                    case 1:
                      rankText = "🥈 2nd";
                      break;
                    default:
                      rankText = "${index + 1}";
                  }

                  return _buildDataRow([
                    rankText,
                    cont.code,
                    cont.name,
                    cont.title,
                    cont.normalVote.toString(),
                    cont.boardVote.toString(),
                    cont.result.toString() + " %",
                  ]);
                }).toList()
              else
                _buildDataRow([
                  "-",
                  "-",
                  "No votes available",
                  "-",
                  "-",
                  "-",
                  "-",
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
                  color: Colors.white,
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
            style: TextStyle(
              fontWeight: index == 0 || index == 6
                  ? FontWeight.bold
                  : FontWeight.normal,
              fontSize: index == 0 || index == 6 ? 18 : 16,
            ),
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
