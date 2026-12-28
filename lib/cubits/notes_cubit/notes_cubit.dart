import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:notes_app/cubits/notes_cubit/notes_states.dart';
import 'package:notes_app/models/note_model.dart';
import 'package:notes_app/utils/constans.dart';

class NoteCubit extends Cubit<NotesStates> {
  NoteCubit() : super(NotesInitialState());

  static NoteCubit get(BuildContext context)=>BlocProvider.of(context);

  List<NoteModel>notes=[];
  Future<void> fetchNote()async{
    var notesBox=Hive.box<NoteModel>(kNotesBox);

    notes=notesBox.values.toList();
    emit(NotesSuccessState());
  }


}