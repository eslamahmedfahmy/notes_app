import 'package:material_ui/material_ui.dart';

class CustomSearchIcon extends StatelessWidget {
  final Icon icon;
  final Function()? function;
  const CustomSearchIcon({
    super.key,required this.icon, this.function,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      width: 46,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white.withValues(alpha: .05),
      ),
      child: IconButton(
        icon:icon,
        onPressed: function,
      ),
    );
  }
}