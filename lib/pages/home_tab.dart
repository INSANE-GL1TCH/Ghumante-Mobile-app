import 'package:material_ui/material_ui.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  static const dummyPlaces = [
    {
      'name': 'Dhampus',
      'region': 'Gandaki',
      'cost': 'NPR 2,500 / day',
      'match': '94% match',
      'alert': 'Permit: Check route requirements',
    },
    {
      'name': 'Bandipur',
      'region': 'Gandaki',
      'cost': 'NPR 2,000 / day',
      'match': '91% match',
      'alert': 'Bus: Check last departure',
    },
    {
      'name': 'Pokhara Lakeside',
      'region': 'Gandaki',
      'cost': 'NPR 3,000 / day',
      'match': '89% match',
      'alert': 'Best season: Autumn & Spring',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Namaste, Traveller',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E2923),
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Find your next trip around Nepal.',
          style: TextStyle(fontSize: 14, color: Color(0xFF557565)),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'YOUR NEXT ADVENTURE',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF245B45),
                  letterSpacing: 1,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Pokhara & Dhampus - 4 days',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text(
                'Est. Budget: NPR 18,500 • 3 stops',
                style: TextStyle(fontSize: 13, color: Color(0xFF557565)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'Picked for you',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E2923),
          ),
        ),
        const SizedBox(height: 10),
        for (final place in dummyPlaces)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      place['name']!,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      place['match']!,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF245B45),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${place['region']} • ${place['cost']}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF557565),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0F5EF),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    place['alert']!,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF245B45),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}