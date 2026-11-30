import 'package:flutter/material.dart';

import 'database_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseHelper().initDatabase();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // LOGIC: database helper and goals list stored in memory
  final DatabaseHelper dbHelper = DatabaseHelper();
  var goals = [];

  @override
  void initState() {
    super.initState();
    loadGoals();
  }

  // LOGIC: load saved goals from SQLite on startup
  Future<void> loadGoals() async {
    var savedGoals = await dbHelper.getGoals();
    setState(() {
      goals = savedGoals;
    });
  }

  // LOGIC: total hours using fold()
  int get totalHours {
    return goals.fold(0, (sum, goal) {
      return sum + (goal['hours'] as int);
    });
  }

  // LOGIC: completed goals count using where()
  int get completedGoals {
    return goals.where((goal) => goal['done'] == true).length;
  }

  // LOGIC: remaining goals count using where()
  int get remainingGoals {
    return goals.where((goal) => goal['done'] == false).length;
  }

  // LOGIC: toggle done status in memory and SQLite
  Future<void> toggleGoal(int i) async {
    int id = goals[i]['id'] as int;
    bool currentDone = goals[i]['done'] == true;
    bool newDone = !currentDone;

    await dbHelper.updateGoal(id, newDone);

    setState(() {
      goals[i]['done'] = newDone;
    });
  }

  // LOGIC: delete goal from memory and SQLite
  Future<void> deleteGoal(int i) async {
    int id = goals[i]['id'] as int;

    await dbHelper.deleteGoal(id);

    setState(() {
      goals.removeAt(i);
    });
  }

  // LOGIC: open second screen, save to SQLite, and add returned goal with id
  Future<void> openAddGoalScreen(BuildContext context) async {
    var result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddGoalScreen()),
    );

    if (result != null) {
      var newGoalMap = result as Map;
      int newId = await dbHelper.insertGoal(newGoalMap);

      setState(() {
        goals.add({
          'id': newId,
          'subject': newGoalMap['subject'],
          'hours': newGoalMap['hours'],
          'done': newGoalMap['done'],
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Builder(
        builder: (context) {
          return Scaffold(
            // STATIC: app bar
            appBar: AppBar(title: const Text('My Study Planner')),
            // STATIC: screen body
            body: Column(
              children: [
                // CONNECTION: summary row connected to getters
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: StatCard(
                          label: 'Total Hours',
                          value: '$totalHours',
                        ),
                      ),
                      Expanded(
                        child: StatCard(
                          label: 'Completed',
                          value: '$completedGoals',
                        ),
                      ),
                      Expanded(
                        child: StatCard(
                          label: 'Remaining',
                          value: '$remainingGoals',
                        ),
                      ),
                    ],
                  ),
                ),
                // STATIC: title text
                const Text('My Study Goals', style: TextStyle(fontSize: 22)),
                // CONNECTION: list connected to goals data and empty message
                Expanded(
                  child: goals.isEmpty
                      ? const Center(
                          child: Text('No study goals yet. Tap + to add one.'),
                        )
                      : ListView.builder(
                          itemCount: goals.length,
                          itemBuilder: (context, index) {
                            var item = goals[index];
                            bool done = item['done'] == true;

                            return Card(
                              child: ListTile(
                                title: Text(
                                  item['subject'] as String,
                                  style: TextStyle(
                                    decoration: done
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                                  ),
                                ),
                                subtitle: Text('${item['hours']} hours'),
                                onTap: () {
                                  toggleGoal(index);
                                },
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Checkbox(
                                      value: done,
                                      onChanged: (val) {
                                        toggleGoal(index);
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete),
                                      onPressed: () {
                                        deleteGoal(index);
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
            // CONNECTION: button opens AddGoalScreen
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                openAddGoalScreen(context);
              },
              child: const Icon(Icons.add),
            ),
          );
        },
      ),
    );
  }
}

// STATIC: reusable card widget for statistics
class StatCard extends StatelessWidget {
  final String label;
  final String value;

  const StatCard({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              value,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(label),
          ],
        ),
      ),
    );
  }
}

// STATIC: second screen for adding a study goal
class AddGoalScreen extends StatefulWidget {
  const AddGoalScreen({super.key});

  @override
  State<AddGoalScreen> createState() => _AddGoalScreenState();
}

class _AddGoalScreenState extends State<AddGoalScreen> {
  // LOGIC: controllers and error message for form inputs
  final TextEditingController subjectController = TextEditingController();
  final TextEditingController hoursController = TextEditingController();
  String errorMessage = '';

  // LOGIC: clean up controllers when screen closes
  @override
  void dispose() {
    subjectController.dispose();
    hoursController.dispose();
    super.dispose();
  }

  // LOGIC: validate fields and return new goal to first screen
  void saveGoal() {
    String subject = subjectController.text.trim();
    String hoursText = hoursController.text.trim();
    int? hours = int.tryParse(hoursText);

    if (subject.isEmpty) {
      setState(() {
        errorMessage = 'Please enter a subject name.';
      });
      return;
    }

    if (int.tryParse(subject) != null || double.tryParse(subject) != null) {
      setState(() {
        errorMessage = 'Subject cannot be only a number.';
      });
      return;
    }

    if (hours == null || hours <= 0) {
      setState(() {
        errorMessage = 'Please enter hours greater than 0.';
      });
      return;
    }

    Navigator.pop(context, {'subject': subject, 'hours': hours, 'done': false});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // STATIC: app bar for second screen
      appBar: AppBar(title: const Text('Add Study Goal')),
      // STATIC: form layout on second screen
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // CONNECTION: subject input field
            TextField(
              controller: subjectController,
              decoration: const InputDecoration(labelText: 'Subject'),
            ),
            const SizedBox(height: 12),
            // CONNECTION: hours input field
            TextField(
              controller: hoursController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Hours'),
            ),
            const SizedBox(height: 12),
            // CONNECTION: validation error message
            if (errorMessage.isNotEmpty)
              Text(errorMessage, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 16),
            // CONNECTION: save button triggers validation and pop
            ElevatedButton(onPressed: saveGoal, child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}
