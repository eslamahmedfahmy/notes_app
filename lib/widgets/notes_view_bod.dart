// ignore_for_file: prefer_const_constructors
// A const Column with these children does not compile on this Flutter version:
// const evaluation of Column's crossAxisAlignment assertion fails. The tree
// below is therefore deliberately non-const.
import 'package:material_ui/material_ui.dart';
import 'package:notes_app/widgets/custom_app_bar.dart';
import 'custom_list_notes_items.dart';

class NotesViewBody extends StatelessWidget {
  const NotesViewBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 10),
        child: Column(
          children: const [
            CustomAppBar(
              icon: Icon(Icons.search),
              title: "Notes",
            ),
            Expanded(child: CustomListNotesItems()),
          ],
        ),
      ),
    );
  }
}
