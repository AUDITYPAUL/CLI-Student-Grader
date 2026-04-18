import 'dart:io';

void main() {
  const title = "Student Grader v1.0";
  final availableSubjects = {"Math", "English", "Bangla", "Science", "ICT"};

  var students = <Map<String, dynamic>>[];
  var isRunning = true;

  do {
    print("""
===== $title =====

1. Add Student
2. Record Score
3. Add Bonus Points
4. Add Comment
5. View All Students
6. View Report Card
7. Class Summary
8. Exit

Choose an option:
""");

    int choice = int.parse(stdin.readLineSync()!);

    switch (choice) {
      case 1:
        addStudent(students, availableSubjects);
        break;
      case 2:
        recordScore(students, availableSubjects);
        break;
      case 3:
        addBonus(students);
        break;
      case 4:
        addComment(students);
        break;
      case 5:
        viewAllStudents(students);
        break;
      case 6:
        reportCard(students);
        break;
      case 7:
        classSummary(students);
        break;
      case 8:
        isRunning = false;
        print("Exiting...");
        break;
      default:
        print("Invalid option!");
    }
  } while (isRunning);
}

void addStudent(List<Map<String, dynamic>> students, Set<String> subjects) {
  print("Enter student name:");
  var name = stdin.readLineSync();

  var student = {
    "name": name,
    "scores": <int>[],
    "subjects": {...subjects},
    "bonus": null,
    "comment": null
  };

  students.add(student);
  print("Student $name added!");
}

void viewAllStudents(List<Map<String, dynamic>> students) {
  for (var s in students) {
    var tags = [
      s["name"],
      "${s["scores"].length} scores",
      if (s["bonus"] != null) "Has Bonus"
    ];

    print(tags.join(", "));
  }
}

void recordScore(
    List<Map<String, dynamic>> students, Set<String> subjects) {
  for (int i = 0; i < students.length; i++) {
    print("$i. ${students[i]["name"]}");
  }

  print("Select student index:");
  int index = int.parse(stdin.readLineSync()!);

  print("Available subjects: $subjects");

  int score;
  while (true) {
    print("Enter score (0-100):");
    score = int.parse(stdin.readLineSync()!);

    if (score >= 0 && score <= 100) {
      break;
    } else {
      print("Invalid score!");
    }
  }

  students[index]["scores"].add(score);
  print("Score added!");
}

void addBonus(List<Map<String, dynamic>> students) {
  print("Select student index:");
  int index = int.parse(stdin.readLineSync()!);

  print("Enter bonus (1-10):");
  int bonus = int.parse(stdin.readLineSync()!);

  var student = students[index];

  if (student["bonus"] == null) {
    student["bonus"] ??= bonus;
    print("Bonus added!");
  } else {
    print("Bonus already exists!");
  }
}

void addComment(List<Map<String, dynamic>> students) {
  print("Select student index:");
  int index = int.parse(stdin.readLineSync()!);

  print("Enter comment:");
  String? comment = stdin.readLineSync();

  students[index]["comment"] = comment;
  print("Comment added!");
}

void reportCard(List<Map<String, dynamic>> students) {
  print("Select student index:");
  int index = int.parse(stdin.readLineSync()!);

  var student = students[index];
  var scores = student["scores"] as List<int>;

  if (scores.isEmpty) {
    print("No scores available!");
    return;
  }

  int sum = 0;
  for (var s in scores) {
    sum += s;
  }

  double avg = sum / scores.length;
  double finalAvg = avg + (student["bonus"] ?? 0);
  if (finalAvg > 100) finalAvg = 100;

  String grade;

  if (finalAvg >= 90) {
    grade = "A";
  } else if (finalAvg >= 80) {
    grade = "B";
  } else if (finalAvg >= 70) {
    grade = "C";
  } else if (finalAvg >= 60) {
    grade = "D";
  } else {
    grade = "F";
  }

  String feedback = switch (grade) {
    "A" => "Outstanding performance!",
    "B" => "Good work, keep it up!",
    "C" => "Satisfactory. Room to improve.",
    "D" => "Needs improvement.",
    "F" => "Failing. Please seek help.",
    _ => "Unknown grade."
  };

  String comment =
      student["comment"]?.toUpperCase() ?? "No comment provided";

  print("""
╔══════════════════════════════╗
║       REPORT CARD            ║
╠══════════════════════════════╝
║ Name: ${student["name"]}
║ Scores: $scores
║ Bonus: +${student["bonus"] ?? 0}
║ Average: ${finalAvg.toStringAsFixed(1)}
║ Grade: $grade
║ Comment: $comment
║ Feedback: $feedback
╚══════════════════════════════╝
""");
}

void classSummary(List<Map<String, dynamic>> students) {
  int total = students.length;

  double totalAvg = 0;
  double highest = 0;
  double lowest = 100;

  int passCount = 0;
  Set<String> gradeSet = {};

  for (var student in students) {
    List<int> scores = student["scores"];

    if (scores.isEmpty) continue;

    int sum = 0;
    for (var mark in scores) {
      sum += mark;
    }

    double avg = sum / scores.length;
    avg += (student["bonus"] ?? 0);

    totalAvg += avg;

    if (avg > highest) highest = avg;
    if (avg < lowest) lowest = avg;

    if (scores.isNotEmpty && avg >= 60) {
      passCount++;
    }

    String grade;

    if (avg >= 90) {
      grade = "A";
    } else if (avg >= 80) {
      grade = "B";
    } else if (avg >= 70) {
      grade = "C";
    } else if (avg >= 60) {
      grade = "D";
    } else {
      grade = "F";
    }

    gradeSet.add(grade);
  }

  var summaryLines = [
    for (var s in students)
      "${s["name"]}: ${s["scores"]}"
  ];

  print("\n--- Student Scores ---");
  for (var line in summaryLines) {
    print(line);
  }

  print("\n--- Class Summary ---");
  print("Total Students: $total");

  print("Class Average: ${total > 0 ? totalAvg / total : 0}");
  print("Highest Average: $highest");
  print("Lowest Average: $lowest");
  print("Passing Students: $passCount");
  print("Grades Present: $gradeSet");
}