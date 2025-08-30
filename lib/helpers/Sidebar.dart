import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:voting_admin/providers/EventProvider.dart';
import 'package:voting_admin/providers/ScoreProvider.dart';
import 'package:voting_admin/utils/Consts.dart';
import 'package:voting_admin/utils/Vary.dart';

class Sidebar {
  static makeSidebar(BuildContext context, mSize, active) {
    Scoreprovider scoreprovider = Provider.of<Scoreprovider>(context);
    Eventprovider eventprovider = Provider.of<Eventprovider>(context);
    return Column(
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
                _makeItem(
                  context,
                  "Event & Level",
                  "/home",
                  isActive: (active == 0) ? true : false,
                ),
                _makeItem(
                  context,
                  "Contestant",
                  "/cont",
                  isActive: (active == 1) ? true : false,
                ),
                _makeItem(
                  context,
                  "User",
                  "/user",
                  isActive: (active == 2) ? true : false,
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 20),
        Container(width: mSize.width / 7, height: 1, color: PRIMARY_COLOR),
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
                ...eventprovider.levels.asMap().entries.map((entry) {
                  final index = entry.key;
                  final level = entry.value;
                  return _makeItem(
                    context,
                    level.name,
                    "/score/${level.id}",
                    isActive: scoreprovider.currIndex == index,
                    index: index,
                  );
                }),
              ],
            ),
          ),
        ),
        SizedBox(height: 80),
        Container(width: mSize.width / 7, height: 1, color: PRIMARY_COLOR),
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
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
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
                    onTap: () {
                      _showLogoutDialog(context);
                    },
                    child: Icon(Icons.logout, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

void _showLogoutDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: true, // tap outside to dismiss
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: const [
            Icon(Icons.logout, color: Colors.red),
            SizedBox(width: 10),
            Text("Logout", style: TextStyle(fontFamily: 'English')),
          ],
        ),
        content: const Text(
          "Are you sure you want to logout?",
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
              var vary = new Vary();
              await vary.delToken();
              context.go('/login');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text("Logout", style: TextStyle(color: Colors.white)),
          ),
        ],
      );
    },
  );
}

_makeItem(
  BuildContext context,
  title,
  link, {
  bool isActive = false,
  int? index,
}) {
  Scoreprovider scoreprovider = Provider.of<Scoreprovider>(context);
  return MouseRegion(
    cursor: SystemMouseCursors.click,
    child: GestureDetector(
      onTap: () {
        if (index != null) {
          scoreprovider.changeCurrIndex(index);
        } else {
          scoreprovider.changeCurrIndex(10);
        }
        context.go(link);
      },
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
