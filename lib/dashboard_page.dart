import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class DashboardPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigoAccent,
        title: Text("Dashboard"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.account_circle),
            onPressed: () {
              Navigator.pushNamed(context, '/profile');
            },
          ),
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              Navigator.pushNamed(context, '/search');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // User Profile Summary
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blueAccent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.indigo,
                    child: Icon(Icons.person, color: Colors.white, size: 30),
                  ),
                  SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Username", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      Text("Average Rating: 4.5", style: TextStyle(fontSize: 16)),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            // Chart Section
            Text("Skill Ratings Overview", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Container(
              height: 300,
              decoration: BoxDecoration(
                color: Colors.indigoAccent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: Offset(0, 3), // changes position of shadow
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  PieChart(
                    PieChartData(
                      sections: getPieChartSections(),
                      centerSpaceRadius: 40, // Space for title
                      borderData: FlBorderData(show: false),
                      sectionsSpace: 2,
                      startDegreeOffset: 0,
                    ),
                  ),
                  Positioned(
                    child: Text(
                      "Skill Ratings",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            // Recent Activity
            Text("Recent Activity", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Expanded(
              child: ListView(
                children: [
                  ListTile(
                    title: Text("Rated User A: 4.8"),
                    subtitle: Text("Great communication skills"),
                  ),
                  ListTile(
                    title: Text("Rated User B: 4.2"),
                    subtitle: Text("Good teamwork"),
                  ),
                  // Add more ListTiles for recent activities
                ],
              ),
            ),

            // Call to Action Buttons
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigoAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: () {
                // Navigate to rating page
              },
              child: Text("Rate Someone", style: TextStyle(color: Colors.white)),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: () {
                // View all ratings
              },
              child: Text("View All Ratings", style: TextStyle(color: Colors.indigoAccent)),
            ),
          ],
        ),
      ),
    );
  }

  List<PieChartSectionData> getPieChartSections() {
    return [
      PieChartSectionData(
        value: 25,
        color: Colors.blue,
        title: 'Communication\n25%',
        radius: 70,
        titleStyle: TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold),
      ),
      PieChartSectionData(
        value: 20,
        color: Colors.green,
        title: 'Teamwork\n20%',
        radius: 70,
        titleStyle: TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold),
      ),
      PieChartSectionData(
        value: 30,
        color: Colors.orange,
        title: 'Leadership\n30%',
        radius: 70,
        titleStyle: TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold),
      ),
      PieChartSectionData(
        value: 25,
        color: Colors.red,
        title: 'Problem-Solving\n25%',
        radius: 70,
        titleStyle: TextStyle(fontSize: 12, color: const Color.fromARGB(255, 255, 255, 255), fontWeight: FontWeight.bold,),
      ),
    ];
  }
}