import 'package:flutter/material.dart';

class MembersPage extends StatelessWidget {
  const MembersPage({super.key});

  // Sample list of mechanics
  final List<Map<String, dynamic>> mechanics = const [
    {
      'name': 'Ram Bahadur',
      'specialty': 'Engine & Gear Specialist',
      'rating': 4.7,
      'experience': '5+ years',
      'imageUrl': null, // You can add image URLs or asset paths here
    },
    {
      'name': 'Sita Kumari',
      'specialty': 'Brake & Suspension',
      'rating': 4.5,
      'experience': '3+ years',
      'imageUrl': null,
    },
    {
      'name': 'Birendra Shah',
      'specialty': 'Tyre & Wheel Expert',
      'rating': 4.8,
      'experience': '7+ years',
      'imageUrl': null,
    },
    {
      'name': 'Krishna Tamang',
      'specialty': 'Electrical & Wiring',
      'rating': 4.6,
      'experience': '4+ years',
      'imageUrl': null,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Meet Our Mechanic Team',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: mechanics.length,
              itemBuilder: (context, index) {
                final mechanic = mechanics[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundColor: const Color(0xFF2196F3),
                      child: mechanic['imageUrl'] != null
                          ? ClipOval(
                              child: Image.network(
                                mechanic['imageUrl'],
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                              ),
                            )
                          : Text(
                              mechanic['name'][0],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                    title: Text(
                      mechanic['name'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),
                        Text(
                          '🛠️ ${mechanic['specialty']}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.star, color: Colors.amber, size: 18),
                            const SizedBox(width: 4),
                            Text(
                              '${mechanic['rating']} / 5',
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(width: 16),
                            const Icon(Icons.schedule, color: Colors.grey, size: 18),
                            const SizedBox(width: 4),
                            Text(
                              '${mechanic['experience']}',
                              style: const TextStyle(
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    isThreeLine: true,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
