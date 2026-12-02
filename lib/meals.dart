
import 'package:flutter/material.dart';
import 'food.dart';
import 'Information.dart';
import 'habits.dart';

class Meals extends StatefulWidget {
  final UserInformation? information;
  final HabitInformation? habits;

  const Meals({
    super.key,
    this.information,
    this.habits,
  });

  @override
  State<Meals> createState() => _MealsState();
}

class _MealsState extends State<Meals> {
  String selectedMeal = '';

  bool get hasDiabetes {
    if (widget.information == null) {
      return false;
    }

    return widget.information!.healthCondition == 'Type 1 Diabetes' ||
        widget.information!.healthCondition == 'Type 2 Diabetes';
  }

  List<Food> get filteredFoodList {
    List<Food> meals = foodList.where((food) {
      if (food.mealType != selectedMeal) {
        return false;
      }

      if (widget.information != null &&
          widget.information!.allergy != 'None' &&
          food.allergens.contains(widget.information!.allergy)) {
        return false;
      }

      if (widget.habits != null) {
        if (widget.habits!.vegan && !food.vegan) {
          return false;
        }

        if (widget.habits!.vegetarian && !food.vegetarian) {
          return false;
        }

        if (widget.habits!.pescetarian && !food.pescetarian) {
          return false;
        }

        if (widget.habits!.sobriety && food.containsAlcohol) {
          return false;
        }
      }

      return true;
    }).toList();

    meals.sort((a, b) {
      int scoreA = 0;
      int scoreB = 0;

      if (widget.habits != null) {
        if (widget.habits!.vegan && a.vegan) {
          scoreA++;
        }

        if (widget.habits!.vegetarian && a.vegetarian) {
          scoreA++;
        }

        if (widget.habits!.pescetarian && a.pescetarian) {
          scoreA++;
        }

        if (widget.habits!.vegan && b.vegan) {
          scoreB++;
        }

        if (widget.habits!.vegetarian && b.vegetarian) {
          scoreB++;
        }

        if (widget.habits!.pescetarian && b.pescetarian) {
          scoreB++;
        }
      }

      return scoreB.compareTo(scoreA);
    });

    return meals;
  }

  Widget buildMealButton(String meal) {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          selectedMeal = meal;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor:
        selectedMeal == meal ? Colors.teal : Colors.grey,
        foregroundColor: Colors.white,
      ),
      child: Text(meal),
    );
  }

  Widget buildFoodCard(Food food) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Image.asset(
              food.image,
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const SizedBox(
                  height: 200,
                  child: Icon(Icons.image_not_supported, size: 50),
                );
              },
            ),
            const SizedBox(height: 12),
            Text(
              food.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text('Calories: ${food.calories}'),
            Text('Fat: ${food.fat} g'),
            Text('Protein: ${food.protein} g'),
            if (hasDiabetes) ...[
              Text('Sugar: ${food.sugar} g'),
              Text('Carbohydrates: ${food.carbohydrates} g'),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Food> meals = filteredFoodList;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Meals'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Text(
            'Choose Your Meal',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          Wrap(
            spacing: 10,
            children: [
              buildMealButton('Breakfast'),
              buildMealButton('Lunch'),
              buildMealButton('Dinner'),
            ],
          ),
          const SizedBox(height: 15),
          Expanded(
            child: selectedMeal == ''
                ? const Center(
              child: Text('Choose a meal to see your recommendation.'),
            )
                : meals.isEmpty
                ? const Center(
              child: Text('No foods match your selections.'),
            )
                : ListView(
              children: [
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text(
                    'Your Best Match',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                buildFoodCard(meals.first),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
