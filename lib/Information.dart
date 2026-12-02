
import 'package:flutter/material.dart';
import 'habits.dart';

class UserInformation {
  final String name;
  final int age;
  final int height;
  final int weight;
  final String healthCondition;
  final String allergy;

  UserInformation(
      this.name,
      this.age,
      this.height,
      this.weight,
      this.healthCondition,
      this.allergy,
      );
}

class Information extends StatefulWidget {
  const Information({super.key});

  @override
  State<Information> createState() => _InformationState();
}

class _InformationState extends State<Information> {
  final TextEditingController _controllerName = TextEditingController();
  final TextEditingController _controllerAge = TextEditingController();
  final TextEditingController _controllerHeight = TextEditingController();
  final TextEditingController _controllerWeight = TextEditingController();

  String healthCondition = 'None';
  String allergy = 'None';
  String errorMessage = '';

  void openHabits() {
    try {
      String name = _controllerName.text.trim();
      int age = int.parse(_controllerAge.text);
      int height = int.parse(_controllerHeight.text);
      int weight = int.parse(_controllerWeight.text);

      if (name.isEmpty || age <= 0 || height <= 0 || weight <= 0) {
        throw Exception('Please enter valid information.');
      }

      UserInformation information = UserInformation(
        name,
        age,
        height,
        weight,
        healthCondition,
        allergy,
      );

      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => const Habits(),
          settings: RouteSettings(arguments: information),
        ),
      );
    } catch (e) {
      setState(() {
        errorMessage = 'Please fill all fields correctly.';
      });
    }
  }

  @override
  void dispose() {
    _controllerName.dispose();
    _controllerAge.dispose();
    _controllerHeight.dispose();
    _controllerWeight.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Information'),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              SizedBox(
                width: 300,
                height: 50,
                child: TextField(
                  controller: _controllerName,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Enter your name',
                  ),
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: 300,
                height: 50,
                child: TextField(
                  controller: _controllerAge,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Enter your age',
                  ),
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: 300,
                height: 50,
                child: TextField(
                  controller: _controllerHeight,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Height in cm',
                  ),
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: 300,
                height: 50,
                child: TextField(
                  controller: _controllerWeight,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Weight in kg',
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Health Condition',
                style: TextStyle(fontSize: 18),
              ),
              DropdownMenu<String>(
                width: 300,
                initialSelection: healthCondition,
                onSelected: (value) {
                  setState(() {
                    healthCondition = value as String;
                  });
                },
                dropdownMenuEntries: const [
                  DropdownMenuEntry(value: 'None', label: 'None'),
                  DropdownMenuEntry(
                    value: 'Prediabetes',
                    label: 'Prediabetes',
                  ),
                  DropdownMenuEntry(
                    value: 'Type 1 Diabetes',
                    label: 'Type 1 Diabetes',
                  ),
                  DropdownMenuEntry(
                    value: 'Type 2 Diabetes',
                    label: 'Type 2 Diabetes',
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'Allergy',
                style: TextStyle(fontSize: 18),
              ),
              DropdownMenu<String>(
                width: 300,
                initialSelection: allergy,
                onSelected: (value) {
                  setState(() {
                    allergy = value as String;
                  });
                },
                dropdownMenuEntries: const [
                  DropdownMenuEntry(value: 'None', label: 'None'),
                  DropdownMenuEntry(value: 'Milk', label: 'Milk'),
                  DropdownMenuEntry(value: 'Eggs', label: 'Eggs'),
                  DropdownMenuEntry(value: 'Peanuts', label: 'Peanuts'),
                  DropdownMenuEntry(
                    value: 'Tree nuts',
                    label: 'Tree nuts',
                  ),
                  DropdownMenuEntry(
                    value: 'Shellfish',
                    label: 'Shellfish',
                  ),
                ],
              ),
              const SizedBox(height: 15),
              Text(
                errorMessage,
                style: const TextStyle(color: Colors.red),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: openHabits,
                child: const Text(
                  'Continue',
                  style: TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
