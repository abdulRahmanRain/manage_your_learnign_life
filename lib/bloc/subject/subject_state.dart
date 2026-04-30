import '../../models/subject_model.dart';

abstract class SubjectState {}

class SubjectInitialState extends SubjectState {}

class SubjectLoadingState extends SubjectState {}

class SubjectLoadedState extends SubjectState {
  final Map<String, List<Subject>> subjects;

  SubjectLoadedState(this.subjects);
}

class SubjectErrorState extends SubjectState {
  final String errorMessage;

  SubjectErrorState({required this.errorMessage});
}





