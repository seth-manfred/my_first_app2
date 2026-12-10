import 'package:flutter/material.dart';

void main() => runApp(const CardApp());

class CardApp extends StatelessWidget {
  const CardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      ),
      home: const Scaffold(body: OverflowBad()),
    );
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    required this.name,
    required this.role,
    required this.phone,
  });

  final String name;
  final String role;
  final String phone;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const CircleAvatar(radius: 32, child: Icon(Icons.person, size: 32)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: textTheme.titleLarge),
                  Text(role),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.phone, size: 16),
                      const SizedBox(width: 4),
                      Text(phone),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Patient {
  const Patient(this.name, this.ward);
  final String name;
  final String ward;
}

class PatientList extends StatelessWidget {
  const PatientList({super.key});

  @override
  Widget build(BuildContext context) {
    const patients = [
      Patient('Jean Mballa', 'Pediatrics'),
      Patient('Marie Atangana', 'Maternity'),
      Patient('Paul Nkodo', 'Emergency'),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Patients')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: patients.length,
        itemBuilder: (context, index) {
          final p = patients[index];
          return Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(p.name),
              subtitle: Text(p.ward),
            ),
          );
        },
      ),
    );
  }
}

class OverflowBad extends StatelessWidget {
  const OverflowBad({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Text(
          'A very very very very very very very very long title for one line',
          style: TextStyle(fontSize: 40),
        ),
        Icon(Icons.star),
      ],
    );
  }
}

class OverflowFixed extends StatelessWidget {
  const OverflowFixed({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: Text(
            'A very very very very very very very very long title for one line',
            style: TextStyle(fontSize: 40),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Icon(Icons.star),
      ],
    );
  }
}