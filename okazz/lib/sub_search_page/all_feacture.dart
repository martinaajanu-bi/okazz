import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:okazz/widgets/search_page_widets.dart';

class AllModelCar extends StatelessWidget {
  const AllModelCar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 17, 17, 17),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.grey[900],
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.arrow_back, color: Colors.white),
                    ),
                  ),
                  Text(
                    'All Model Car',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  Text('')
                ],
              ),
              SizedBox(height: 20),
              SizedBox(
                child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    children: [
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
                    ]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
