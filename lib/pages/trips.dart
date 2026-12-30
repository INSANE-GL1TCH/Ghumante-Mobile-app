import 'package:material_ui/material_ui.dart';

class TripsTab extends StatelessWidget {
  const TripsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'TRIPS',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color(0xFF245B45),
        ),
      ),
    );
  }
}