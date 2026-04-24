import 'package:flutter/material.dart';

void main() {
  runApp(BirthdayApp());
}

class BirthdayApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Birthday Reminder', home: BirthdayHomePage());
  }
}

class BirthdayHomePage extends StatefulWidget {
  @override
  _BirthdayHomePageState createState() => _BirthdayHomePageState();
}

class _BirthdayHomePageState extends State<BirthdayHomePage> {
  List birthdays = [];

  void addBirthday(String name, DateTime date) {
    setState(() {
      birthdays.add({'name': name, 'date': date});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Birthdays 🎂")),
      body: ListView.builder(
        itemCount: birthdays.length,
        itemBuilder: (context, index) {
          final b = birthdays[index];
          return ListTile(
            title: Text(b['name']),
            subtitle: Text(b['date'].toString()),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showAddDialog(),
        child: Icon(Icons.add),
      ),
    );
  }

  void showAddDialog() {
    String name = "";
    DateTime selectedDate = DateTime.now();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add Birthday"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration: InputDecoration(labelText: "Name"),
                onChanged: (value) => name = value,
              ),
              ElevatedButton(
                child: Text("Pick Date"),
                onPressed: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(1900),
                    lastDate: DateTime(2100),
                  );
                  if (date != null) selectedDate = date;
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                addBirthday(name, selectedDate);
                Navigator.pop(context);
              },
              child: Text("Save"),
            ),
          ],
        );
      },
    );
  }
}
