import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:okazz/sub_search_page/all_feacture.dart';
import 'package:okazz/widgets/search_page_widets.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // bouton du back + text + button de position
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.arrow_back, color: Colors.white),
                ),
                Text(
                  'Buy Car',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      backgroundColor: const Color.fromARGB(255, 17, 17, 17),
                      context: context,
                      builder: (_) => Container(
                        width: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: 10, left: 10, right: 10, bottom: 15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Select Your location",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 10),
                              TextField(
                                decoration: InputDecoration(
                                  prefixIcon: Icon(Icons.search),
                                  labelText: 'Search Location',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                                onChanged: (value) {},
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Popular Cities",
                                style: TextStyle(
                                  fontSize: 25,
                                  color:
                                      const Color.fromARGB(255, 207, 206, 206),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 10),
                              Expanded(
                                child: GridView.count(
                                    crossAxisCount: 4,
                                    crossAxisSpacing: 6,
                                    mainAxisSpacing: 6,
                                    childAspectRatio: 0.7,
                                    children: [
                                      LocationCard(
                                          image: 'assets/images/location1.jpg',
                                          name: 'Jaipur'),
                                      LocationCard(
                                          image: 'assets/images/location2.jpg',
                                          name: 'chennai'),
                                      LocationCard(
                                          image: 'assets/images/location3.jpg',
                                          name: 'Chicago'),
                                      LocationCard(
                                          image: 'assets/images/location4.jpg',
                                          name: 'Houston'),
                                      LocationCard(
                                          image: 'assets/images/location5.jpg',
                                          name: 'Phoenix'),
                                      LocationCard(
                                          image: 'assets/images/location6.jpg',
                                          name: 'kolkata'),
                                      LocationCard(
                                          image: 'assets/images/location7.jpg',
                                          name: 'Mumbai'),
                                      LocationCard(
                                          image: 'assets/images/location8.jpg',
                                          name: 'Delhi'),
                                    ]),
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.home, color: Colors.white),
                  ),
                ),
                // Placeholder for alignment
              ],
            ),
          ),
          SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.all(15),
            child: TextField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: const TextStyle(color: Colors.white54),
                filled: true,
                fillColor: Colors.grey[900],
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                prefixIcon: Icon(Icons.search, color: Colors.white54),
                suffixIcon: Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 255, 205, 4),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.tune, color: Colors.black),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {},
            ),
          ),
          SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  ChipModel(name: 'Honda'),
                  ChipModel(name: 'Toyota'),
                  ChipModel(name: 'BMW'),
                  ChipModel(name: 'Mercedes'),
                  ChipModel(name: 'Audi'),
                  ChipModel(name: 'Tesla'),
                  ChipModel(name: 'Ford'),
                  ChipModel(name: 'Chevrolet'),
                  ChipModel(name: 'Hyundai'),
                ],
              ),
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Feactured',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                TextButton(
                  onPressed: () {
                    Get.to(() => AllModelCar());
                  },
                  child:
                      Text('See All', style: TextStyle(color: Colors.yellow)),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          SizedBox(
            height: 90,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                SizedBox(width: 10),
                CarModel(
                    carName: 'Mercedes',
                    carImage: 'assets/images/mercedes.jpg'),
                SizedBox(width: 10),
                CarModel(
                    carName: 'Chevrolet',
                    carImage: 'assets/images/chevrolet.jpg'),
                SizedBox(width: 10),
                CarModel(
                    carName: 'rolls-royce',
                    carImage: 'assets/images/roll_roys_34.jpg'),
                SizedBox(width: 10),
                CarModel(carName: 'bmw', carImage: 'assets/images/bmw.jpg'),
                SizedBox(width: 10),
                CarModel(
                    carName: 'lomborghini',
                    carImage: 'assets/images/lambo_decapo.jpg'),
                SizedBox(width: 10),
                CarModel(
                    carName: 'Nissan', carImage: 'assets/images/nissan.jpg'),
                SizedBox(width: 10),
                CarModel(
                    carName: 'Mustang', carImage: 'assets/images/mustang.jpg'),
                SizedBox(width: 10),
                CarModel(
                    carName: 'Bugatti', carImage: 'assets/images/bugatti.jpg')
              ],
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Popular Comparaisons',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                TextButton(
                  onPressed: () {},
                  child:
                      Text('View All', style: TextStyle(color: Colors.yellow)),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          SizedBox(
            height: 200,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                SizedBox(width: 15),
                InfoCar(
                  imageCar: 'assets/images/audi.jpg',
                  nameCar: 'Audi',
                  priceCar: '\$40,000',
                  noteCar: '4.7',
                  speedCar: '220 km/h',
                  seatCar: '5 seats',
                  batteryCar: '110hp',
                ),
                SizedBox(width: 10),
                InfoCar(
                  imageCar: 'assets/images/tesla.jpg',
                  nameCar: 'Tesla',
                  priceCar: '\$80,000',
                  noteCar: '4.9',
                  speedCar: '250 km/h',
                  seatCar: '5 seats',
                  batteryCar: '120hp',
                ),
                SizedBox(width: 10),
                InfoCar(
                  imageCar: 'assets/images/bmw.jpg',
                  nameCar: 'BMW X5',
                  priceCar: '\$70,000',
                  noteCar: '4.8',
                  speedCar: '240 km/h',
                  seatCar: '5 seats',
                  batteryCar: '115hp',
                ),
                SizedBox(width: 10),
                InfoCar(
                  imageCar: 'assets/images/blog_vivacar.jpg',
                  nameCar: 'Aventador GX',
                  priceCar: '\$450,000',
                  noteCar: '4.9',
                  speedCar: '300 km/h',
                  seatCar: '5 seats',
                  batteryCar: '150hp',
                ),
                SizedBox(width: 10),
                InfoCar(
                  imageCar: 'assets/images/youndari.jpg',
                  nameCar: 'Hyndari Elantra',
                  priceCar: '\$30,000',
                  noteCar: '4.6',
                  speedCar: '180 km/h',
                  seatCar: '5 seats',
                  batteryCar: '100hp',
                ),
                SizedBox(width: 10),
                InfoCar(
                  imageCar: 'assets/images/SUV.jpg',
                  nameCar: 'SUV',
                  priceCar: '\$28,000',
                  noteCar: '4.5',
                  speedCar: '170 km/h',
                  seatCar: '5 seats',
                  batteryCar: '95hp',
                ),
                SizedBox(width: 10),
                InfoCar(
                  imageCar: 'assets/images/nissan.jpg',
                  nameCar: 'nissan',
                  priceCar: '\$55,000',
                  noteCar: '4.8',
                  speedCar: '260 km/h',
                  seatCar: '4 seats',
                  batteryCar: '130hp',
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'New Car in Your City',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                TextButton(
                  onPressed: () {},
                  child:
                      Text('View All', style: TextStyle(color: Colors.yellow)),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.all(15),
            child: SizedBox(
              child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.7,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    Cardcar(image: 'assets/images/nova_ring.jpg'),
                    Cardcar(image: 'assets/images/lexus.jpg'),
                    Cardcar(image: 'assets/images/lexus_v4.jpg'),
                    Cardcar(image: 'assets/images/lamborgini_j3.jpg'),
                    Cardcar(image: 'assets/images/karting.jpg'),
                    Cardcar(image: 'assets/images/tesla_v8.jpg'),
                  ]),
            ),
          )
        ],
      ),
    );
  }
}
