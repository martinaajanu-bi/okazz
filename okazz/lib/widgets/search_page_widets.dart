
import 'package:flutter/material.dart';

class ChipModel extends StatelessWidget {
  const ChipModel({
    super.key,
    required this.name,
  });

  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Text(
          name,
          style: TextStyle(color: Colors.white, fontSize: 14),
        ),
      ),
    );
  }
}

class LocationCard extends StatelessWidget {
  const LocationCard({
    super.key,
    required this.image,
    required this.name,
  });

  final String image;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Cardcar(
          height: 50,
          width: 50,
          image: image,
        ),
        SizedBox(height: 3),
        Text(name, style: TextStyle(fontSize: 8, color: Colors.white)),
      ],
    );
  }
}

class Cardcar extends StatelessWidget {
  const Cardcar(
      {super.key,
      required this.image,
      this.height = double.infinity,
      this.width = 150});

  final String image;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        image: DecorationImage(
          image: NetworkImage(image),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class InfoCar extends StatelessWidget {
  const InfoCar({
    super.key,
    this.imageCar = 'https://example.com/car.jpg',
    this.nameCar = 'Mercedes-Benz',
    this.priceCar = '\$50,000',
    this.noteCar = '4.5',
    this.speedCar = '200 km/h',
    this.seatCar = 'seats',
    this.batteryCar = '105hp',
  });

  final String imageCar;
  final String nameCar;
  final String priceCar;
  final String noteCar;
  final String speedCar;
  final String seatCar;
  final String batteryCar;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: 250,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        image: DecorationImage(
          image: AssetImage(imageCar),
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nameCar,
                      style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                    Text(
                      priceCar,
                      style: TextStyle(fontSize: 14, color: Colors.white),
                    ),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.yellow, size: 12),
                        SizedBox(width: 5),
                        Text(noteCar,
                            style:
                                TextStyle(fontSize: 12, color: Colors.white)),
                      ],
                    ),
                  ],
                ),
                CircleAvatar(
                  backgroundColor: const Color.fromARGB(70, 255, 255, 255),
                  child: Icon(Icons.favorite, color: Colors.red),
                ),
              ],
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: const Color.fromARGB(70, 255, 255, 255)),
                  child: Row(
                    children: [
                      Icon(Icons.event_seat, color: Colors.white, size: 10),
                      SizedBox(width: 5),
                      Text(
                        speedCar,
                        style: TextStyle(fontSize: 10, color: Colors.white, fontWeight:FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: const Color.fromARGB(70, 255, 255, 255)),
                  
                  child: Row(
                    children: [
                      Icon(Icons.speed, color: Colors.white, size: 10),
                      SizedBox(width: 5),
                      Text(
                        seatCar,
                        style: TextStyle(fontSize: 10, color: Colors.white, fontWeight:FontWeight.bold,)
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: const Color.fromARGB(70, 255, 255, 255)),
                  
                  child: Row(
                    children: [
                      Icon(Icons.bolt, color: Colors.white, size: 10),
                      SizedBox(width: 5),
                      Text(
                        batteryCar,
                        style: TextStyle(fontSize: 10, color: Colors.white, fontWeight:FontWeight.bold,)
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class CarModel extends StatelessWidget {
  const CarModel({super.key, required this.carImage, required this.carName});
 

  final String carImage;
  final String carName;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 60,
          width: 60,
          decoration: BoxDecoration(
            border: Border.all(
                color: const Color.fromARGB(255, 45, 94, 47), width: 3),
            shape: BoxShape.circle,
            image: DecorationImage(
              image: AssetImage(carImage),
              fit: BoxFit.cover,
            ),
          ),
        ),
        SizedBox(height: 10),
        Text(
          carName,
          style: TextStyle(
              fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ],
    );
  }
}

class MarkCar extends StatelessWidget {
  const MarkCar({
    super.key,
    required this.name,
    required this.image
  });

  final String name ;
  final String image;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height:200,
      decoration:BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey[900],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children:[
            Image.asset(image),
            SizedBox(height:10),
            Text(name, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20), )
        ]
      )
    
    
    );
  }
}