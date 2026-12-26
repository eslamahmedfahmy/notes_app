import 'package:material_ui/material_ui.dart';
import 'package:notes_app/widgets/custom_app_bar.dart';
import 'custom_list_notes_items.dart';

class NotesViewBody extends StatelessWidget {
  const NotesViewBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Padding(
        padding: EdgeInsets.only(left: 24, right: 24, top: 10),
        child: Column(
          children: [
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