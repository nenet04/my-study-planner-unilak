import 'package:material_ui/material_ui.dart';
//import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}

// ROOT WIDGET
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Study Planner',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
        ),
        useMaterial3: true,
      ),
      home: const StudyPlannerScreen(),
    );
  }
}

// MAIN SCREEN
class StudyPlannerScreen extends StatelessWidget {
  const StudyPlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // STATIC: APP BAR
      appBar: AppBar(
        title: const Text('My Study Planner'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      // STATIC: MAIN SCREEN CONTENT
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // STATIC: SCREEN HEADING
            const Text(
              'My Study Goals',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            // STATIC: STUDY GOAL CARDS
            Expanded(
              child: ListView(
                children: const [

                  // Goal 1
                  Card(
                    child: ListTile(
                      leading: Icon(
                        Icons.menu_book,
                        color: Colors.indigo,
                      ),
                      title: Text('fundamental of algorithm.'),
                      subtitle: Text('Study Hours: 3 hours'),
                    ),
                  ),

                  // Goal 2
                  Card(
                    child: ListTile(
                      leading: Icon(
                        Icons.computer,
                        color: Colors.indigo,
                      ),
                      title: Text('Mobile App Development'),
                      subtitle: Text('Study Hours: 4 hours'),
                    ),
                  ),

                  // Goal 3
                  Card(
                    child: ListTile(
                      leading: Icon(
                        Icons.science,
                        color: Colors.indigo,
                      ),
                      title: Text('Database Systems'),
                      subtitle: Text('Study Hours: 2 hours'),
                    ),
                  ),

                ],
              ),
            ),
          ],
        ),
      ),

      // STATIC: FLOATING ACTION BUTTON
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        tooltip: 'Add Study Goal',
        child: const Icon(Icons.add),
      ),
    );
  }
}
