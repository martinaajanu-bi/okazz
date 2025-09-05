import 'package:flutter/material.dart';
import 'package:okazz/widgets/search_page_widets.dart';

class Findingofcar extends StatelessWidget {
  const Findingofcar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: EdgeInsets.all(10),
        child: ListView(
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Color.fromARGB(255, 63, 62, 62),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 25,
                            backgroundImage:
                                AssetImage("assets/1000002657.jpg"),
                          ),
                          SizedBox(width: 80),
                          Icon(Icons.location_on, color: Colors.white),
                          SizedBox(width: 4),
                          Text(
                            "Hyderabad",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(Icons.keyboard_arrow_down,
                              color: Colors.white, size: 20),
                        ],
                      ),
                      SizedBox(width: 40),
                      Icon(Icons.more_vert, color: Colors.white),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            "Let’s Find Your ",
                            style: TextStyle(
                              fontSize: 22,
                              color: Colors.yellow,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(Icons.directions_car,
                              color: Colors.yellow, size: 26),
                        ],
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Favorite",
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Car Here",
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.yellow,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.search, color: Colors.white),
                        SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            style: TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Search",
                              hintStyle: TextStyle(color: Colors.grey),
                            ),
                          ),
                        ),
                        /*  Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.yellow,
                            shape: BoxShape.circle,
                          ),
                          child:  Icon(Icons.tune,
                              color: Colors.black, size: 20),
                        )*/

                        // ],
                        // ),
                        // ),
                        GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              backgroundColor: Colors.transparent,
                              isScrollControlled: true,
                              builder: (context) {
                                return DraggableScrollableSheet(
                                  initialChildSize: 0.6,
                                  minChildSize: 0.4,
                                  maxChildSize: 0.9,
                                  builder: (context, scrollController) {
                                    return Container(
                                      decoration: BoxDecoration(
                                        color: Color.fromARGB(255, 40, 40, 40),
                                        borderRadius: BorderRadius.vertical(
                                          top: Radius.circular(20),
                                        ),
                                      ),
                                      padding: EdgeInsets.all(16),
                                      child: SingleChildScrollView(
                                        controller: scrollController,
                                        child: LocationSelector(),
                                      ),
                                    );
                                  },
                                );
                              },
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.yellow,
                              shape: BoxShape.circle,
                            ),
                            child:
                                Icon(Icons.tune, color: Colors.black, size: 20),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("All Brands",
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold)),
                Text("View All", style: TextStyle(color: Colors.yellow)),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            SizedBox(
              height: 80,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  BrandIcon(name: "Mercedes", image: "assets/mercedes.png"),
                  SizedBox(width: 40),
                  BrandIcon(name: "Audi", image: "assets/Audi.png"),
                  SizedBox(width: 40),
                  BrandIcon(name: "Tesla", image: "assets/Tesla.png"),
                  SizedBox(width: 40),
                  BrandIcon(name: "BMW", image: "assets/BMW.png"),
                  SizedBox(width: 40),
                  BrandIcon(name: "Ferrari", image: "assets/Ferarri.png"),
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("All Collections",
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold)),
                Text("View All", style: TextStyle(color: Colors.yellow)),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            CarCard(
              image: "Screenshot_20250826-151140_2.png",
              title: "Foro B-Max",
              price: "\$ 380.000",
              rating: "4.4",
              seat: "Seat",
              km: "315km",
              hp: "105hp",
            ),
            SizedBox(
              height: 15,
            ),
            CarCard(
              image: "Screenshot_20250826-151140_6.png",
              title: "Dacia Logan",
              price: "\$ 320.000",
              rating: "4.3",
              seat: "Seat",
              km: "290km",
              hp: "90hp",
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 40, 40, 40),
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          SizedBox(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.yellow,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: () {
                //  ChipModel(),
              },
              child: Icon(Icons.home, color: Colors.yellow, size: 28),
            ),
          ),
          Icon(Icons.search, color: Colors.white, size: 28),
          SizedBox(
            width: 20,
          ),
          Icon(Icons.favorite_border, color: Colors.white, size: 28),
          SizedBox(
            width: 20,
          ),
          Icon(Icons.person, color: Colors.white, size: 28),
        ],
      ),
    );
  }
}

class BrandIcon extends StatelessWidget {
  final String image;
  final String name;
  const BrandIcon({super.key, required this.image, required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 15),
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            radius: 28,
            backgroundImage: AssetImage(image),
          ),
          SizedBox(height: 5),
          Text(name, style: TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }
}

class CarCard extends StatelessWidget {
  final String image, title, price, rating, seat, km, hp;
  const CarCard({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.rating,
    required this.seat,
    required this.km,
    required this.hp,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child:
                Image.asset(image, width: double.infinity, fit: BoxFit.cover),
          ),
          Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold)),
                Text(price,
                    style: TextStyle(fontSize: 16, color: Colors.white)),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.yellow, size: 16),
                    Text(rating, style: TextStyle(color: Colors.white)),
                  ],
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _infoChip(Icons.event_seat, seat),
                    _infoChip(Icons.directions_car, km),
                    _infoChip(Icons.bolt, hp),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoChip(IconData icon, String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 14),
          SizedBox(width: 4),
          Text(text, style: TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }
}

class LocationSelector extends StatelessWidget {
  LocationSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 63, 62, 62),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Select your location",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(Icons.search, color: Colors.white),
                SizedBox(
                  width: 8,
                ),
                Expanded(
                  child: TextField(
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Enter your location manually",
                      hintStyle: TextStyle(color: Colors.grey),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Text(
            "Popular Cities",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 15),
          GridView.count(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            crossAxisCount: 4,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: [
              CityCard(
                  name: "Hyderabad",
                  image: "assets/Screenshot_20250707-073159_2.png"),
              CityCard(
                  name: "Kolkata",
                  image: "assets/Screenshot_20250826-151140_2.png"),
              CityCard(
                  name: "Pune",
                  image: "assets/Screenshot_20250826-151140_4.png"),
              CityCard(
                  name: "Jaipur",
                  image: "assets/Screenshot_20250826-151140_6.png"),
              CityCard(name: "Delhi", image: "assets/1000067235.jpg"),
              CityCard(name: "Bengaluru", image: "assets/onbording.PNG"),
              CityCard(name: "Mumbai", image: "assets/1000065446.jpg"),
              CityCard(name: "Chennai", image: "assets/1000067235.jpg"),
            ],
          ),
        ],
      ),
    );
  }
}

class CityCard extends StatelessWidget {
  final String image;
  final String name;

  CityCard({super.key, required this.image, required this.name});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            image,
            height: 50,
            width: 50,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(height: 6),
        Text(
          name,
          style: TextStyle(color: Colors.white, fontSize: 12),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
