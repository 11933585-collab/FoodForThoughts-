
import 'package:flutter/material.dart';
import 'Information.dart';
import 'summary.dart';

class HabitInformation {
  final UserInformation information;
  final bool vegetarian;
  final bool vegan;
  final bool pescetarian;
  final bool sobriety;

  HabitInformation(
      this.information,
      this.vegetarian,
      this.vegan,
      this.pescetarian,
      this.sobriety,
      );
}

class Habits extends StatefulWidget {
  const Habits({super.key});

  @override
  State<Habits> createState() => _HabitsState();
}

class _HabitsState extends State<Habits> {
  bool vegetarian = false;
  bool vegan = false;
  bool pescetarian = false;
  bool sobriety = false;

  void openSummary() {
    final information =
    ModalRoute.of(context)!.settings.arguments as UserInformation;

    HabitInformation habits = HabitInformation(
      information,
      vegetarian,
      vegan,
      pescetarian,
      sobriety,
    );

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const Summary(),
        settings: RouteSettings(arguments: habits),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health and Habits'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 25),
            const Text(
              'Select Your Habits',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Vegetarian'),
                Checkbox(
                  value: vegetarian,
                  onChanged: (bool? value) {
                    setState(() {
                      vegetarian = value as bool;
                    });
                  },
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Vegan'),
                Checkbox(
                  value: vegan,
                  onChanged: (bool? value) {
                    setState(() {
                      vegan = value as bool;
                    });
                  },
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Pescetarian'),
                Checkbox(
                  value: pescetarian,
                  onChanged: (bool? value) {
                    setState(() {
                      pescetarian = value as bool;
                    });
                  },
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Sobriety'),
                Checkbox(
                  value: sobriety,
                  onChanged: (bool? value) {
                    setState(() {
                      sobriety = value as bool;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: openSummary,
              child: const Text(
                'Continue',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
