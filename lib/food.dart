
class Food {
  String name;
  String image;
  String mealType;
  int calories;
  double fat;
  double sugar;
  double carbohydrates;
  double protein;
  List<String> ingredients;
  List<String> allergens;
  bool vegetarian;
  bool vegan;
  bool pescetarian;
  bool containsAlcohol;

  Food(
      this.name,
      this.image,
      this.mealType,
      this.calories,
      this.fat,
      this.sugar,
      this.carbohydrates,
      this.protein,
      this.ingredients,
      this.allergens,
      this.vegetarian,
      this.vegan,
      this.pescetarian,
      this.containsAlcohol,
      );
}

List<Food> foodList = [
  Food(
    'Labneh Sandwich with Vegetables',
    'assets/images/Labneh_vegetables.jpg',
    'Breakfast',
    350, 12.0, 3.0, 45.0, 6.0,
    ['Labneh', 'Bread', 'Cucumber', 'Tomato', 'Olive oil'],
    ['Milk', 'Wheat'],
    true, false, true, false,
  ),
  Food(
    'Oatmeal',
    'assets/images/Oatmeal.jpg',
    'Breakfast',
    250, 5.0, 8.0, 40.0, 9.0,
    ['Oats', 'Milk', 'Banana'],
    ['Milk'],
    true, false, true, false,
  ),
  Food(
    'Eggs and Toast',
    'assets/images/Eggs_toast.jpg',
    'Breakfast',
    300, 15.0, 2.0, 28.0, 17.0,
    ['Eggs', 'Bread', 'Butter'],
    ['Eggs', 'Wheat', 'Milk'],
    true, false, true, false,
  ),
  Food(
    'Manakish Zaatar',
    'assets/images/manakish_zaatar.jpg',
    'Breakfast',
    350, 15.0, 2.0, 42.0, 9.0,
    ['Dough', 'Zaatar', 'Olive oil', 'Sesame'],
    ['Wheat', 'Sesame'],
    true, false, true, false,
  ),
  Food(
    'Fatteh Hummus',
    'assets/images/Fatteh.jpg',
    'Breakfast',
    400, 18.0, 3.0, 45.0, 14.0,
    ['Chickpeas', 'Pita bread', 'Tahini', 'Garlic', 'Lemon', 'Olive oil'],
    ['Wheat', 'Sesame'],
    true, true, true, false,
  ),
  Food(
    'Grilled Chicken with Vegetables',
    'assets/images/Grilled-Chicken.jpg',
    'Lunch',
    350, 8.0, 5.0, 15.0, 45.0,
    ['Chicken', 'Carrots', 'Broccoli', 'Olive oil'],
    [],
    false, false, false, false,
  ),
  Food(
    'Rice and Chicken',
    'assets/images/Ricechicken.jpg',
    'Lunch',
    550, 12.0, 2.0, 65.0, 40.0,
    ['Chicken', 'Rice', 'Olive oil', 'Spices'],
    [],
    false, false, false, false,
  ),
  Food(
    'Stuffed Zucchini',
    'assets/images/Stuffed-Zucchini.jpg',
    'Lunch',
    300, 12.0, 8.0, 30.0, 18.0,
    ['Zucchini', 'Rice', 'Ground beef', 'Tomato', 'Spices'],
    [],
    false, false, false, false,
  ),
  Food(
    'Cabbage Rolls',
    'assets/images/Cabbagerolls.jpg',
    'Lunch',
    350, 10.0, 7.0, 35.0, 18.0,
    ['Cabbage', 'Rice', 'Ground beef', 'Tomato', 'Garlic'],
    [],
    false, false, false, false,
  ),
  Food(
    'Grilled Fish',
    'assets/images/Grilledfish.jpg',
    'Lunch',
    300, 12.0, 1.0, 2.0, 35.0,
    ['Fish', 'Lemon', 'Garlic', 'Olive oil'],
    ['Fish'],
    false, false, true, false,
  ),
  Food(
    'Red Sauce Pasta',
    'assets/images/Redpasta.jpg',
    'Dinner',
    450, 10.0, 8.0, 65.0, 14.0,
    ['Pasta', 'Tomato sauce', 'Garlic', 'Olive oil', 'Parmesan'],
    ['Wheat', 'Milk'],
    true, false, true, false,
  ),
  Food(
    'Falafel',
    'assets/images/Falafel.jpg',
    'Dinner',
    400, 20.0, 3.0, 40.0, 13.0,
    ['Chickpeas', 'Parsley', 'Onion', 'Garlic', 'Spices'],
    [],
    true, true, true, false,
  ),
  Food(
    'Tabbouleh Salad',
    'assets/images/Tabbouleh.jpg',
    'Dinner',
    180, 10.0, 3.0, 15.0, 4.0,
    ['Parsley', 'Tomato', 'Bulgur', 'Onion', 'Lemon', 'Olive oil'],
    ['Wheat'],
    true, true, true, false,
  ),
  Food(
    'Grilled Cheese',
    'assets/images/Grilledcheese.jpg',
    'Dinner',
    400, 20.0, 4.0, 35.0, 18.0,
    ['Bread', 'Cheese', 'Butter'],
    ['Wheat', 'Milk'],
    true, false, true, false,
  ),
  Food(
    'Stuffed Chicken Peppers',
    'assets/images/Stuffedchickenpeppers.jpg',
    'Dinner',
    450, 14.0, 8.0, 40.0, 42.0,
    ['Chicken', 'Bell peppers', 'Rice', 'Tomato', 'Spices'],
    [],
    false, false, false, false,
  ),
];
