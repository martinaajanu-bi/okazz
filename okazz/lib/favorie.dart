import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:okazz/cartPage.dart';
import 'package:okazz/models/cars.dart';
import 'package:okazz/widgets/cars_items.dart';

class FavoriePage extends StatefulWidget {
  const FavoriePage({super.key});

  @override
  State<FavoriePage> createState() => _FavoriePageState();
}

class _FavoriePageState extends State<FavoriePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 40,
                    height: 40,
                    child: IconButton(
                      style: IconButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          27,
                          255,
                          255,
                          255,
                        ),
                      ),
                      onPressed: () {},
                      icon: Icon(Icons.arrow_back, color: Colors.white),
                    ),
                  ),
                  Text(
                    'Buy Car',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(
                    width: 40,
                    height: 40,
                    child: IconButton(
                      style: IconButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          27,
                          255,
                          255,
                          255,
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Cartpage(),
                          ),
                        );
                      },
                      icon: Icon(
                        Icons.shopping_cart_outlined,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),

            // Bannière promotionnelleS
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.amber, Colors.amber],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Stack(
                children: [
                  Positioned(
                    left: 20,
                    top: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'xxxxxxxxxxxxxxxxxxxxxxxxx',
                          style: TextStyle(color: Colors.black, fontSize: 10),
                        ),
                        Text(
                          'Latest Car Offers',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 35,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '40% & Deals',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 30,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 10),
                        Container(
                          child: FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: Colors.black,
                              shape: ContinuousRectangleBorder(
                                borderRadius: BorderRadiusDirectional.circular(
                                  120,
                                ),
                              ),
                            ),
                            onPressed: () {},
                            child: const Text("Oder Now "),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  Positioned(
                    right: 10,
                    top: 20,
                    child: Image.asset('assets/images/cars.png', width: 300),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            GridView.builder(
              itemCount: carData.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.84,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemBuilder: (context, index) {
                return CarsItems(car: carData[index]);
              },
            ),
          ],
        ),
      ),
    );
  }
}
