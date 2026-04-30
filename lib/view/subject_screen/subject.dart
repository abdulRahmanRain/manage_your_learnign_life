import 'package:college_routine_app/bloc/subject/subject_bloc.dart';
import 'package:college_routine_app/bloc/subject/subject_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SubjectsScreen extends StatelessWidget {
  final String? selectedDay;

  const SubjectsScreen({super.key, this.selectedDay});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FC),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: BlocBuilder<SubjectBloc, SubjectState>(
            builder: (context, state) {

              /// LOADING
              if (state is SubjectLoadingState) {
                return const Center(child: CircularProgressIndicator());
              }

              /// LOADED
              else if (state is SubjectLoadedState) {

                final Map<String, List> subjectsByDay = state.subjects;

                /// ✅ ONLY CHANGE: FILTER LOGIC (NO UI CHANGE)
                final Map<String, List> filteredSubjects =
                selectedDay == null
                    ? subjectsByDay
                    : {
                  selectedDay!: subjectsByDay[selectedDay] ?? []
                };

                if (filteredSubjects.isEmpty ||
                    filteredSubjects.values.every((e) => e.isEmpty)) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.book_outlined,
                            size: 80, color: Colors.grey[400]),
                        const SizedBox(height: 10),
                        const Text(
                          "No Subjects Found",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "Add from Add Routine screen",
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    /// HEADER (UNCHANGED)
                    const Text(
                      "Your Subjects",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3142),
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      "Day-wise class routine",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// SUMMARY CARD (UNCHANGED UI)
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF8E2DE2),
                            Color(0xFF4A00E0),
                            Color(0xFF00C9FF),
                          ],
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              "${filteredSubjects.values.fold(0, (a, b) => a + b.length)} Subjects Total",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const Icon(Icons.menu_book, color: Colors.white),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    /// LIST (UNCHANGED UI)
                    Expanded(
                      child: ListView(
                        children: filteredSubjects.entries.map((entry) {
                          final day = entry.key;
                          final subjects = entry.value;

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              /// SHOW DAY ONLY IF NOT FILTERED
                              if (selectedDay == null)
                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                  child: Text(
                                    day,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF2D3142),
                                    ),
                                  ),
                                ),

                              ...subjects.map((subject) {
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 14),
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(color: Colors.purple.shade200),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        subject.subjectName,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 10),

                                      _row(Icons.access_time, subject.classTime, Colors.deepPurple),
                                      const SizedBox(height: 6),
                                      _row(Icons.room, subject.classRoom, Colors.blue),
                                      const SizedBox(height: 6),
                                      _row(Icons.person, subject.lectureName, Colors.green),
                                    ],
                                  ),
                                );
                              }),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                );
              }

              /// ERROR
              else if (state is SubjectErrorState) {
                return Center(
                  child: Text(
                    state.errorMessage,
                    style: const TextStyle(color: Colors.red),
                  ),
                );
              }

              /// INITIAL
              return const Center(child: Text("No Data"));
            },
          ),
        ),
      ),
    );
  }

  Widget _row(IconData icon, String text, Color color) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 8),
        Expanded(child: Text(text)),
      ],
    );
  }
}