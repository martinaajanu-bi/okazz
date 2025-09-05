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
                    onTap: (){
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
              SizedBox(height:20),
              SizedBox(
                child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    children: [
                      MarkCar(name:"fors", image:'assets/images/logo/Alfa_Romeo.png'),
                      MarkCar(name:"fors", image:'assets/images/logo/audi.png'),
                      MarkCar(name:"fors", image:'assets/images/logo/kia.png'),
                      MarkCar(name:"fors", image:'assets/images/logo/mercedes.png'),
                      MarkCar(name:"fors", image:'assets/images/logo/volkswagen.png'),
                      MarkCar(name:"fors", image:'assets/images/logo/Ford.png'),
                      MarkCar(name:"fors", image:'assets/images/logo/Tesla.png'),
                      MarkCar(name:"fors", image:'assets/images/logo/Chevrolet.png'),
                      MarkCar(name:"fors", image:'assets/images/logo/audi.png'),
                      MarkCar(name:"fors", image:'assets/images/logo/BMW.png'),
                      MarkCar(name:"fors", image:'assets/images/logo/ferrari.png'),
                    ]),
              ),
            ],
        
          ),
        ),
      ),
    );
  }
}

