import 'package:flutter_test/flutter_test.dart';
import 'package:notes_app/cubits/add_note_cubit/add_note_cubit.dart';
import 'package:notes_app/cubits/add_note_cubit/add_note_states.dart';
import 'package:notes_app/models/note_model.dart';

void main() {
  test('a failed save is reported instead of swallowed', () async {
    // No box is open, so the write throws; the cubit must say so.
    final cubit = AddNoteCubit();
    final states = <AddNoteStates>[];
    final sub = cubit.stream.listen(states.add);

    await cubit.addNote(NoteModel(
      title: 'Title',
      subTitle: 'Note',
      date: 'Dec 26',
      color: 0xff000000,
    ));
    await Future<void>.delayed(Duration.zero);

    expect(states.whereType<AddNoteSuccessState>(), isEmpty);
    expect(states.last, isA<AddNoteFaliureState>());
    await sub.cancel();
    await cubit.close();
  });
}
