class RoutineModel {
  final String id;
  final String subject;
  final String classRoom;
  final String day;
  final DateTime startTime;
  final DateTime endTime;
  final String lectureName;
  final String classType;

  RoutineModel({
    required this.id,
    required this.subject,
    required this.classRoom,
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.lectureName,
    required this.classType,
  });
}