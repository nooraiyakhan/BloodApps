import 'package:bloodapp/newnumberpage.dart';
import 'package:bloodapp/number.dart';
import 'package:carousel_indicator/carousel_indicator.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class Newhomepage extends StatefulWidget {
  const Newhomepage({super.key});

  @override
  State<Newhomepage> createState() => _NewhomepageState();
}

class _NewhomepageState extends State<Newhomepage> {
  final List<String> sliderPic = [
    'assets/life.jpg',
    'assets/free.jpg',
    'assets/findblood.jpg',
  ];

  int pageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final slides = [
      Column(
        children: [
          Container(
            height: 300,
            width: MediaQuery.of(context).size.width,
            margin: const EdgeInsets.all(6.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              image: const DecorationImage(
                image: AssetImage('assets/life.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const Text(
            'We Save Lives',
            style: TextStyle(
              color: Colors.black54,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Connecting blood donors with recipients',
            style: TextStyle(
              color: Colors.black26,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.justify,
          )
        ],
      ),
      Column(
        children: [
          Container(
            height: 300,
            width: MediaQuery.of(context).size.width,
            margin: const EdgeInsets.all(6.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              image: const DecorationImage(
                image: AssetImage('assets/findblood.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const Text(
            'Find Blood',
            style: TextStyle(
              color: Colors.black54,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'We match and connect with nearby donors',
            style: TextStyle(
              color: Colors.black26,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.justify,
          )
        ],
      ),
      Column(
        children: [
          Container(
            height: 300,
            width: MediaQuery.of(context).size.width,
            margin: const EdgeInsets.all(6.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              image: const DecorationImage(
                image: AssetImage('assets/donor.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const Text(
            'Forever Free',
            style: TextStyle(
              color: Colors.black54,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "You don't have to pay for anything",
            style: TextStyle(
              color: Colors.black26,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.justify,
          )
        ],
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              CarouselSlider(
                items: slides,
                options: CarouselOptions(
                  height: 380,
                  autoPlay: false,
                  onPageChanged: (value, reason) {
                    setState(() {
                      pageIndex = value;
                    });
                  },
                ),
              ),
              const SizedBox(height: 10),
              CarouselIndicator(
                count: sliderPic.length,
                index: pageIndex,
                activeColor: Colors.redAccent,
                color: Colors.grey,
                space: 5,
                height: 8,
                width: 8,
              ),
              const SizedBox(height: 50),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Numberpage()),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.redAccent,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  padding: const EdgeInsets.only(
                    left: 55,
                    right: 55,
                    top: 10,
                    bottom: 10,
                  ),
                  child: const Text(
                    'Sign Up',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w300,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Newnumberpage()),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.redAccent,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  padding: const EdgeInsets.only(
                    left: 58,
                    right: 58,
                    top: 10,
                    bottom: 10,
                  ),
                  child: const Text(
                    'Sign In',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w300,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
