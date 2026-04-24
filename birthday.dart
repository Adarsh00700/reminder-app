class Birthday {
  String name;
  DateTime date;

  Birthday({required this.name, required this.date});

  Map<String, dynamic> toJson() => {
    'name': name,
    'date': date.toIso8601String(),
  };

  factory Birthday.fromJson(Map<String, dynamic> json) {
    return Birthday(name: json['name'], date: DateTime.parse(json['date']));
  }
}
