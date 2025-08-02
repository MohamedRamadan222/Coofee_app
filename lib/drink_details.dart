import 'package:coffee_app/model.dart';
import 'package:flutter/material.dart';

import 'components/qty_widget.dart';
import 'components/toggle_widget.dart';

class DrinkDetails extends StatefulWidget {
  const DrinkDetails({super.key});

  @override
  State<DrinkDetails> createState() => _DrinkDetailsState();
}

class _DrinkDetailsState extends State<DrinkDetails> {
  final PageController _controller = PageController(viewportFraction: 0.50);
  double _currentPage = 0;

  @override
  void initState() {
    _controller.addListener(() {
      setState(() {
        _currentPage = _controller.page ?? 1;
      });
    });
    super.initState();
  }

  // logic
  int selectedIndex = 0;

  // access model

  final drinks = DrinkModel.drinks;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 1 Widget
          Positioned(
            top: 80,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      drinks[_currentPage.round()].name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    Text(
                      drinks[_currentPage.round()].title,
                      style: TextStyle(fontWeight: FontWeight.normal),
                    ),
                  ],
                ),
                Text(
                  drinks[_currentPage.round()].price,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
              ],
            ),
          ),
          // 2 Widget
          PageView.builder(
            controller: _controller,
            scrollDirection: Axis.horizontal,
            itemCount: drinks.length,
            itemBuilder: (context, index) {
              final scale = 1 - (_currentPage - index).abs() * 1;
              final translateY = (_currentPage - index).abs() * 400;
              return Transform.translate(
                offset: Offset(translateY, 0),
                child: Transform.scale(
                  scale: scale.clamp(0.5, 1.0),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Positioned(
                            bottom: 150,
                            right: 0,
                            left: 0,
                            child: Image.asset("assets/drinks/Ellipse 2.png"),
                          ),
                          Image.asset(
                            drinks[index].image,
                            height: 800,
                            fit: BoxFit.contain,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          // multi selection
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ...List.generate(4, (index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.black87),
                              color: selectedIndex == index
                                  ? Colors.orange
                                  : Colors.white,
                            ),
                            child: Icon(
                              Icons.align_vertical_center_outlined,
                              color: selectedIndex == index
                                  ? Colors.white
                                  : Colors.black54,
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: ToggleWidget()),
                      SizedBox(width: 20),
                      Expanded(child: QtyWidget()),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // switcher
        ],
      ),
    );
  }
}
