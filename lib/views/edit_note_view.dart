import 'package:material_ui/material_ui.dart';
import 'package:notes_app/models/note_model.dart';
import 'package:notes_app/widgets/edit_note_view_body.dart';

class EditNoteView extends StatelessWidget {
  final NoteModel noteModel;
  const EditNoteView({ super.key,required this.noteModel });

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body:  SafeArea(child: EditNoteViewBody(noteModel: noteModel,)),
    );
  }
}