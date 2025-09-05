import 'package:flutter/material.dart';
import 'package:okazz/models/cars.dart';

class CarsItems extends StatefulWidget {
  final CarModel car;

  const CarsItems({super.key, required this.car});

  @override
  State<CarsItems> createState() => _CarsItemsState();
}

class _CarsItemsState extends State<CarsItems> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // information des voitures
      },
      child: Card(
        color: Colors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          side: BorderSide(color: Colors.black12),
        ),
        elevation: 0.1,
        child: Column(
          children: [
            Hero(
              tag: widget.car.image,
              child: Container(
                height: 200,
                alignment: Alignment.topRight,
                width: double.infinity,
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: NetworkImage(widget.car.image),
                  ),
                ),
                child: SizedBox(
                  width: 30,
                  height: 30,
                  child: IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: const Color.fromARGB(114, 255, 255, 255),
                    ),
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      setState(() {
                        isFavorite = !isFavorite;
                      });
                    },
                    icon: Icon(
                      Icons.favorite,
                      color: isFavorite ? Colors.red : Colors.grey[300],
                      size: 20,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.car.name,
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      Text(
                        '\$${widget.car.currentPrice}',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 11,
                        ),
                      ),
                      SizedBox(width: 5),
                      Text(
                        '\$${widget.car.originalPrice}',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 11,
                          color: Colors.red,
                        ),
                      ),
                      SizedBox(width: 5),
                      Text(
                        '${widget.car.pourcentage}',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 11,
                          color: Colors.amber,
                        ),
                      ),
                      SizedBox(width: 5),
                      Text(
                        '${widget.car.donne}',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 11,
                          color: Colors.amber,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// CarouselViewa
