
import 'package:flutter/material.dart';
import 'Information.dart';
import 'habits.dart';
import 'meals.dart';

class Summary extends StatelessWidget {
  const Summary({super.key});

  @override
  Widget build(BuildContext context) {
    final habits =
    ModalRoute.of(context)!.settings.arguments as HabitInformation;

    final information = habits.information;

    double heightInMeters = information.height / 100;
    double bmi = information.weight / (heightInMeters * heightInMeters);

    String selectedHabits = '';

    if (habits.vegetarian) {
      selectedHabits += 'Vegetarian\n';
    }

    if (habits.vegan) {
      selectedHabits += 'Vegan\n';
    }

    if (habits.pescetarian) {
      selectedHabits += 'Pescetarian\n';
    }

    if (habits.sobriety) {
      selectedHabits += 'Sobriety\n';
    }

    if (selectedHabits == '') {
      selectedHabits = 'None';
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Summary'),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                'Personal Information',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              Text('Name: ${information.name}'),
              Text('Age: ${information.age}'),
              Text('Height: ${information.height} cm'),
              Text('Weight: ${information.weight} kg'),
              const SizedBox(height: 20),
              const Text(
                'Health Information',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              Text('Health Condition: ${information.healthCondition}'),
              Text('Allergy: ${information.allergy}'),
              const SizedBox(height: 20),
              const Text(
                'Habits',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              Text(selectedHabits),
              const SizedBox(height: 20),
              const Text(
                'BMI',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                bmi.toStringAsFixed(1),
                style: const TextStyle(fontSize: 24),
              ),
              const SizedBox(height: 10),
              const Text(
                'BMI is a screening measurement, not a diagnosis. '
                    'For teenagers, interpretation depends on age and sex.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 25),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => Meals(
                        information: information,
                        habits: habits,
                      ),
                    ),
                  );
                },
                child: const Text('Select Meals'),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).pop();
                  Navigator.of(context).pop();
                },
                child: const Text('Back to Home'),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
