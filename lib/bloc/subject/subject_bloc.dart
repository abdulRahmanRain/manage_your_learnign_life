import 'package:flutter_bloc/flutter_bloc.dart';
import 'subject_event.dart';
import 'subject_state.dart';
import '../../models/subject_model.dart';


class SubjectBloc extends Bloc<SubjectEvent, SubjectState> {
  Map<String, List<Subject>> _subjects = {};

  SubjectBloc() : super(SubjectInitialState()) {

    /// LOAD
    on<LoadSubjectEvent>((event, emit) {
      emit(SubjectLoadedState(_subjects));
    });

    /// ADD SUBJECT (DAY-WISE)
    on<AddSubjectEvent>((event, emit) {
      final subject = event.subject;

      final day = subject.day; // IMPORTANT

      if (_subjects[day] == null) {
        _subjects[day] = [];
      }

      _subjects[day]!.add(subject);

      emit(SubjectLoadedState(Map.from(_subjects)));
    });
  }
}






