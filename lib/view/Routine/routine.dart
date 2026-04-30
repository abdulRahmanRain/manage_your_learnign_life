import 'package:college_routine_app/view/subject_screen/subject.dart';
import 'package:flutter/material.dart';

class RoutineDays extends StatelessWidget {
  const RoutineDays({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> weekDays = [
      {"day": "Sunday", "icon": Icons.wb_sunny},
      {"day": "Monday", "icon": Icons.work},
      {"day": "Tuesday", "icon": Icons.school},
      {"day": "Wednesday", "icon": Icons.auto_awesome},
      {"day": "Thursday", "icon": Icons.menu_book},
      {"day": "Friday", "icon": Icons.star},
      {"day": "Saturday", "icon": Icons.weekend},
    ];

    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FC),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header
              const Text(
                "Weekly Routine",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D3142),
                ),
              ),

              const SizedBox(height: 4),

              Text(
                "All your weekly schedule in one place",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),

              const SizedBox(height: 22),

              /// Grid Days
              Expanded(
                child: GridView.builder(
                  itemCount: weekDays.length,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 18,
                    crossAxisSpacing: 18,

                  ),
                  itemBuilder: (context, index) {
                    final day = weekDays[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SubjectsScreen(selectedDay: day['day']),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF8E2DE2),
                              Color(0xFF4A00E0),
                              Color(0xFF00C9FF),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.purple.withOpacity(0.25),
                              blurRadius: 14,
                              spreadRadius: 2,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              /// Icon
                              Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  day["icon"],
                                  color: Colors.white,
                                  size: 32,
                                ),
                              ),

                              const SizedBox(height: 16),

                              /// Day Name
                              Text(
                                day["day"],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 6),

                              const Text(
                                "View Schedule",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}