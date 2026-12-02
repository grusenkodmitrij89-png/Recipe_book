class Ingredient {
  final String name;
  final double amount;
  final String unit;

  Ingredient({required this.name, required this.amount, required this.unit});

  factory Ingredient.fromJson(Map<String, dynamic> json) {
    return Ingredient(
      name: json['name'] as String,
      amount: (json['amount'] as num).toDouble(),
      unit: json['unit'] as String,
    );
  }

  String formattedAmount(int baseServings, int targetServings) {
    final scaled = (amount / baseServings) * targetServings;
    if (scaled >= 10) {
      return '${scaled.round()} $unit';
    }
    final formatted = scaled % 1 == 0
        ? scaled.toInt().toString()
        : scaled.toStringAsFixed(1);
    return '$formatted $unit';
  }
}

class RecipeStep {
  final int step;
  final String text;
  final int timerSec;

  RecipeStep({required this.step, required this.text, required this.timerSec});

  factory RecipeStep.fromJson(Map<String, dynamic> json) {
    return RecipeStep(
      step: json['step'] as int,
      text: json['text'] as String,
      timerSec: (json['timer_sec'] as num?)?.toInt() ?? 0,
    );
  }
}

class Recipe {
  final String id;
  final String title;
  final String description;
  final String cuisine;
  final String category;
  final int prepTimeMin;
  final int cookTimeMin;
  final int baseServings;
  final int caloriesPer100g;
  final String imageUrl;
  final List<Ingredient> ingredients;
  final List<RecipeStep> steps;

  Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.cuisine,
    required this.category,
    required this.prepTimeMin,
    required this.cookTimeMin,
    required this.baseServings,
    required this.caloriesPer100g,
    required this.imageUrl,
    required this.ingredients,
    required this.steps,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'] as String,
      title: json['title'] as String,
      description: (json['description'] as String?) ?? '',
      cuisine: json['cuisine'] as String,
      category: json['category'] as String,
      prepTimeMin: json['prep_time_min'] as int,
      cookTimeMin: json['cook_time_min'] as int,
      baseServings: (json['base_servings'] as int?) ?? 2,
      caloriesPer100g: (json['calories_per_100g'] as int?) ?? 0,
      imageUrl: (json['image_url'] as String?) ?? '',
      ingredients: (json['ingredients'] as List<dynamic>)
          .map((e) => Ingredient.fromJson(e as Map<String, dynamic>))
          .toList(),
      steps: (json['steps'] as List<dynamic>)
          .map((e) => RecipeStep.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
