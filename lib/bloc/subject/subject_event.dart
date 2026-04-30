import '../../models/subject_model.dart';

abstract class SubjectEvent {}

class AddSubjectEvent extends SubjectEvent {
  final Subject subject;

  AddSubjectEvent({required this.subject});
}

class DeleteSubjectEvent extends SubjectEvent {
  final String id;

  DeleteSubjectEvent({required this.id});
}

class LoadSubjectEvent extends SubjectEvent {}







