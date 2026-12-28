import 'package:material_ui/material_ui.dart';

class CustomCircleColor extends StatelessWidget {
  final bool isActive;
  final Color color;
  const CustomCircleColor({
    super.key,required this.isActive,required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return isActive?CircleAvatar(
      radius: MediaQuery.of(context).size.height*.03,
      backgroundColor:Colors.white ,
      child: CircleAvatar(
        backgroundColor: color,
        radius: MediaQuery.of(context).size.height*.0275,
      ),
    ): CircleAvatar(
      backgroundColor: color,
      radius: MediaQuery.of(context).size.height*.03,
    );
  }
}