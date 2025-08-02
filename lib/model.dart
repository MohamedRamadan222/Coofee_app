class DrinkModel {
  final String image;
  final String name;
  final String title;
  final String price;

  DrinkModel({
    required this.image,
    required this.name,
    required this.title,
    required this.price,
  });

  static List<DrinkModel> drinks = [
    DrinkModel(
      image: "assets/drinks/chocolate.png",
      name: "MilkShake",
      title: "20 flavors of your drink",
      price: "\$5.00",
    ),
    DrinkModel(
      image: "assets/drinks/Banana.png",
      name: "Banana Shake",
      title: "Delicious banana shake",
      price: "\$4.50",
    ),
    DrinkModel(
      image: "assets/drinks/BrownieIsland.png",
      name: "Brownie Island",
      title: "Chocolate brownie delight",
      price: "\$6.00",
    ),
    DrinkModel(
      image: "assets/drinks/Peanut Butter.png",
      name: "Peanut Butter Shake",
      title: "Creamy peanut butter shake",
      price: "\$5.00",
    ),
    DrinkModel(
      image: "assets/drinks/Salted Caramel.png",
      name: "Salted Caramel",
      title: "Salty and sweet caramel",
      price: "\$5.50",
    ),
    DrinkModel(
      image: "assets/drinks/Strawberry.png",
      name: "Strawberry Shake",
      title: "Fresh strawberry delight",
      price: "\$4.75",
    ),
    DrinkModel(
      image: "assets/drinks/BrownieIsland.png",
      name: "Brownie Island",
      title: "Chocolate brownie delight",
      price: "\$6.00",
    ),
  ];
}
