import 'package:material_ui/material_ui.dart';

class SavedTab extends StatelessWidget {
  const SavedTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'SAVED TRIP',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color(0xFF245B45),
        ),
      ),
    );
  }
}