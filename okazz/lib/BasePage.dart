import 'package:flutter/material.dart';
import 'package:okazz/FindingOfCar.dart';
import 'package:okazz/SearchPage.dart';
import 'package:okazz/favorie.dart';
import 'package:okazz/profile.dart';

class BasePage extends StatefulWidget {
  const BasePage({super.key});

  @override
  State<BasePage> createState() => _BasePageState();
}

class _BasePageState extends State<BasePage> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: const Color.fromARGB(255, 17, 17, 17),
      bottomNavigationBar: Container(
        width: 100,
        margin: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            buildNavItem(Icons.home, 0),
            buildNavItem(Icons.search, 1),
            buildNavItem(Icons.favorite_border, 2),
            buildNavItem(Icons.person, 3),
          ],
        ),
      ),
      body: selectedIndex == 0
          ?  Findingofcar()
          : selectedIndex == 1
          ? SearchPage()
          : selectedIndex == 2
          ? FavoriePage()
          :selectedIndex == 3
          ? Profile()
              : null,
    );
  }

  Widget buildNavItem(IconData icon, int index) {
    bool isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color.fromARGB(255, 255, 205, 4)
              : Colors.grey[800],
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: isSelected ? Colors.black : Colors.white,
          size: 26,
        ),
      ),
    );
  }
}
