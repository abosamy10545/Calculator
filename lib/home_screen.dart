import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int number1 = 0;
  int number2 = 0;
  int result = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.only(top: 20, left: 2),

            width: 390,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Color(0xff40b34a),
            ),
            child: Center(
              child: Container(
                width: 370,
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.black,
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 10),
                    Container(
                      width: 80,
                      height: 110,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        color: Color(0xff40b34a),
                      ),
                      alignment: Alignment.center,
                      child: Text('$number1', style: TextStyle(fontSize: 40)),
                    ),
                    const SizedBox(width: 25),
                    Container(
                      width: 80,
                      height: 110,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        color: Color(0xff40b34a),
                      ),
                      alignment: Alignment.center,
                      child: Text('$number2', style: TextStyle(fontSize: 40)),
                    ),
                    const SizedBox(width: 20),
                    Text(
                      '=',
                      style: TextStyle(color: Colors.white, fontSize: 80),
                    ),
                    const SizedBox(width: 20),
                    Container(
                      width: 80,
                      height: 110,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Color(0xff40b34a),
                      ),
                      alignment: Alignment.center,
                      child: Text('$result', style: TextStyle(fontSize: 40)),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                'The first Number',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'The Second Number',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const SizedBox(width: 30),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        number1++;
                      });
                    },
                    child: Container(
                      width: 40,
                      height: 40,

                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: Colors.white, width: 1),
                      ),

                      child: Icon(
                        Icons.add,
                        color: Color(0xff40b34a),
                        size: 35,
                      ),
                    ),
                  ),
                  const SizedBox(width: 40),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        number1--;
                      });
                    },
                    child: Container(
                      width: 40,
                      height: 40,

                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: Colors.white, width: 1),
                      ),

                      child: Icon(
                        Icons.remove,
                        color: Color(0xff40b34a),
                        size: 30,
                      ),
                    ),
                  ),
                  const SizedBox(width: 80),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        number2++;
                      });
                    },
                    child: Container(
                      width: 40,
                      height: 40,

                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: Colors.white, width: 1),
                      ),

                      child: Icon(
                        Icons.add,
                        color: Color(0xff40b34a),
                        size: 30,
                      ),
                    ),
                  ),
                  const SizedBox(width: 40),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        number2--;
                      });
                    },
                    child: Container(
                      width: 40,
                      height: 40,

                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: Colors.white, width: 1),
                      ),

                      child: Icon(
                        Icons.remove,
                        color: Color(0xff40b34a),
                        size: 30,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 35),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    result = number1 + number2;
                  });
                },
                child: Text(
                  '+  Addition',
                  style: TextStyle(color: Colors.black, fontSize: 20),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    result = number1 - number2;
                  });
                },
                child: Text(
                  '-  subtraction',
                  style: TextStyle(color: Colors.black, fontSize: 20),
                ),
              ),
            ],
          ),
          const SizedBox(height: 35),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    result = number1 * number2;
                  });
                },
                child: Text(
                  '*  multiplication',
                  style: TextStyle(color: Colors.black, fontSize: 20),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    result = number1 ~/ number2;
                  });
                },
                child: Text(
                  '/  division',
                  style: TextStyle(color: Colors.black, fontSize: 20),
                ),
              ),
            ],
          ),
          const SizedBox(height: 35),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    result = number1 ^ number2;
                  });
                },
                child: Text(
                  '^ exponentiation',
                  style: TextStyle(color: Colors.black, fontSize: 20),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    result = number1 % number2;
                  });
                },
                child: Text(
                  '%  modulus',
                  style: TextStyle(color: Colors.black, fontSize: 20),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          CircleAvatar(
            backgroundColor: Color(0xff40b34a),
            backgroundImage: AssetImage('assets/images/back.png'),
            radius: 80,
            child: TextButton(
              onPressed: () {
                setState(() {
                  number1 = 0;
                  number2 = 0;
                  result = 0;
                });
              },
              child: Text(
                'Reset all',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
