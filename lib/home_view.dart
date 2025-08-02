import 'package:coffee_app/components/drink_item.dart';
import 'package:coffee_app/drink_details.dart';
import 'package:coffee_app/model.dart';
import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  ScrollController controller = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            SizedBox(height: 0),
            Expanded(
              child: ListView.builder(
                controller: controller,
                itemCount: DrinkModel.drinks.length,
                itemBuilder: (context, index) {
                  final drink = DrinkModel.drinks[index];
                  return AnimatedBuilder(
                    animation: controller,
                    builder: (context, child) {
                      double offset = (index - controller.offset / 140).abs();
                      double scale = 1 - (offset * 0.1);
                      scale = scale.clamp(0.9, 1.0);
                      return Transform.scale(
                        scale: scale,
                        child: GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (c) => DrinkDetails()),
                          ),
                          child: DrinkItem(
                            image: drink.image,
                            name: drink.name,
                            title: drink.title,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
