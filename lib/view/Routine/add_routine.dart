


import 'package:college_routine_app/bloc/subject/subject_bloc.dart';
import 'package:college_routine_app/bloc/subject/subject_event.dart';
import 'package:college_routine_app/view/home_screen/home_screen.dart';
import 'package:college_routine_app/view/subject_screen/subject.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/subject_model.dart';

class RoutineApp extends StatefulWidget {
  const RoutineApp({super.key});

  @override
  State<RoutineApp> createState() => _RoutineAppState();
}

class _RoutineAppState extends State<RoutineApp> {
  final TextEditingController subjectCountController = TextEditingController();

  List<Map<String, TextEditingController>> subjects = [];

  /// Generate dynamic subject fields
  void generateSubjectFields() {
    final int count = int.tryParse(subjectCountController.text) ?? 0;

    for (var subject in subjects) {
      for (var controller in subject.values) {
        controller.dispose();
      }
    }

    subjects = List.generate(
      count,
          (index) => {
        "day": TextEditingController(),
        "subjectName": TextEditingController(),
        "classTime": TextEditingController(),
        "classRoom": TextEditingController(),
        "lectureName": TextEditingController(),
      },
    );

    setState(() {});
  }

  /// Time Picker
  Future<void> pickTime(int index) async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime != null) {
      setState(() {
        subjects[index]["classTime"]!.text = pickedTime.format(context);
      });
    }
  }

  /// Save all subjects
  void saveRoutine() {
    for (var subject in subjects) {
      final newSubject = Subject(
        day: subject["day"]!.text,
        subjectName: subject["subjectName"]!.text,
        classTime: subject["classTime"]!.text,
        classRoom: subject["classRoom"]!.text,
        lectureName: subject["lectureName"]!.text,
      );

      context.read<SubjectBloc>().add(
        AddSubjectEvent(subject: newSubject),
      );
    }

    /// clear controllers
    for (var subject in subjects) {
      for (var controller in subject.values) {
        controller.clear();
      }
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Routine Saved Successfully!"),
        backgroundColor: Color(0xFF6C63FF),
      ),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => MainScreen(selectedIndex: 1),
      ),
    );
  }

  /// Reusable TextField (UNCHANGED UI)
  Widget buildTextField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    bool readOnly = false,
    VoidCallback? onTap,
  }) {
    return TextField(
      controller: controller,
      readOnly: readOnly,
      onTap: onTap,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: const Color(0xFF6C63FF)),
        labelText: label,
        labelStyle: const TextStyle(
          color: Color(0xFF6C63FF),
          fontWeight: FontWeight.w500,
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.purple.shade200),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
          borderSide: BorderSide(
            color: Color(0xFF6C63FF),
            width: 2,
          ),
        ),
      ),
    );
  }

  /// Subject Card (ONLY FIXED DAY DROPDOWN LOGIC)
  Widget buildSubjectCard(int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.purple.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.18),
            blurRadius: 14,
            spreadRadius: 2,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER (UNCHANGED)
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF8E2DE2),
                        Color(0xFF4A00E0),
                        Color(0xFF00C9FF),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.menu_book_rounded,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  "Subject ${index + 1}",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3142),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            /// DAY DROPDOWN (FIXED LOGIC ONLY)
            DropdownButtonFormField<String>(
              value: subjects[index]["day"]!.text.isEmpty
                  ? null
                  : subjects[index]["day"]!.text,
              decoration: const InputDecoration(
                labelText: "Select Day",
                border: OutlineInputBorder(),
              ),
              items: const [
                "Sunday",
                "Monday",
                "Tuesday",
                "Wednesday",
                "Thursday",
                "Friday",
                "Saturday",
              ]
                  .map(
                    (day) => DropdownMenuItem(
                  value: day,
                  child: Text(day),
                ),
              )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  subjects[index]["day"]!.text = value ?? "";
                });
              },
            ),

            const SizedBox(height: 14),

            /// SUBJECT NAME
            buildTextField(
              label: "Subject Name",
              icon: Icons.book,
              controller: subjects[index]["subjectName"]!,
            ),

            const SizedBox(height: 14),

            /// CLASS TIME
            buildTextField(
              label: "Class Time",
              icon: Icons.access_time,
              controller: subjects[index]["classTime"]!,
              readOnly: true,
              onTap: () => pickTime(index),
            ),

            const SizedBox(height: 14),

            /// CLASS ROOM
            buildTextField(
              label: "Class Room Name",
              icon: Icons.meeting_room,
              controller: subjects[index]["classRoom"]!,
            ),

            const SizedBox(height: 14),

            /// LECTURE NAME
            buildTextField(
              label: "Lecture Name",
              icon: Icons.person,
              controller: subjects[index]["lectureName"]!,
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    subjectCountController.dispose();

    for (var subject in subjects) {
      for (var controller in subject.values) {
        controller.dispose();
      }
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FC),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          const Text(
                "Add Routine",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D3142),
                ),
              ),

              const SizedBox(height: 4),

              Text(
                "Plan your subjects beautifully",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),

              const SizedBox(height: 20),

              /// Top Card
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF8E2DE2),
                      Color(0xFF4A00E0),
                      Color(0xFF00C9FF),
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        "Build your perfect college routine!",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.calendar_today,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              /// Subject Count
              buildTextField(
                label: "How many subjects do you have?",
                icon: Icons.numbers,
                controller: subjectCountController,
              ),

              const SizedBox(height: 16),

              /// Generate Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: generateSubjectFields,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    "Generate Subjects",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              ...List.generate(
                subjects.length,
                    (index) => buildSubjectCard(index),
              ),

              if (subjects.isNotEmpty)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: saveRoutine,
                    child: const Text("Save Routine"),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}



/// /// Header
//