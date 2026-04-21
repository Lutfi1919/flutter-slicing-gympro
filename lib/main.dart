import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 3, 3, 3)),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        actions: [Padding(padding: EdgeInsetsGeometry.only(right: 20), child: (
          (Icon(Icons.notifications))
        ),)],
        title: Center(child: Text("GymPro")),
        leading: Padding(padding: EdgeInsetsGeometry.only(left: 10), child: (
          (Icon(Icons.menu))
        ),)
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Navbar"),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: "Navbar"),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: "Navbar"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Navbar"),
        ]
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsetsGeometry.only(right: 230, top: 20),
            child: Text(
              "Select Program",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          Padding(
            padding: EdgeInsetsGeometry.only(top: 15, left: 10, bottom: 25),
            child: Row(
              children: [
                Padding(
                  padding: EdgeInsetsGeometry.only(right: 5),
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Icon(Icons.fitness_center, size: 30),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      elevation: 0,
                      side: BorderSide(color: Colors.black, width: 2),
                      shape: CircleBorder(),
                      padding: EdgeInsets.all(20),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.only(right: 5),
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Icon(Icons.bike_scooter, size: 30),
                    style: ElevatedButton.styleFrom(
                      shape: CircleBorder(),
                      backgroundColor: Colors.transparent,
                      elevation: 0,
                      side: BorderSide(color: Colors.black, width: 2),
                      padding: EdgeInsets.all(20),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.only(right: 5),
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Icon(Icons.directions_run_outlined, size: 30),
                    style: ElevatedButton.styleFrom(
                      shape: CircleBorder(),
                      backgroundColor: Colors.transparent,
                      elevation: 0,
                      side: BorderSide(color: Colors.black, width: 2),
                      padding: EdgeInsets.all(20),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.only(right: 5),
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Icon(Icons.heart_broken, size: 30),
                    style: ElevatedButton.styleFrom(
                      shape: CircleBorder(),
                      backgroundColor: Colors.transparent,
                      elevation: 0,
                      side: BorderSide(color: Colors.black, width: 2),
                      padding: EdgeInsets.all(20),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.only(right: 5),
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Icon(Icons.shopping_bag_rounded, size: 30),
                    style: ElevatedButton.styleFrom(
                      shape: CircleBorder(),
                      backgroundColor: Colors.transparent,
                      elevation: 0,
                      side: BorderSide(color: Colors.black, width: 2),
                      padding: EdgeInsets.all(20),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsetsGeometry.only(right: 15, left: 15), 
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: Icon(Icons.fitness_center,),
                      title: Padding(
                        padding: EdgeInsetsGeometry.only(bottom: 5),
                        child: Text("Gymnastic")
                      ),
                      subtitle: Row(
                        children: [
                          Padding(
                            padding: EdgeInsetsGeometry.only(right: 3),
                            child: Icon(Icons.timer_sharp, size: 15, ),
                          ),
                          Text("11:40AM - 13:00PM"),
                          SizedBox(width: 30),
                          Padding(
                            padding: EdgeInsetsGeometry.only(right: 3),
                            child: Icon(Icons.home, size: 15, ),
                          ),
                          Text("Botas"),
                        ],
                      )
                    ),
                  );
                },
              ),
            ) 
          ),
          Divider(),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   children: [
          //     Padding(
          //       padding: EdgeInsetsGeometry.only(bottom: 8),
          //       child: Row(
          //         children: [
          //           Icon(Icons.home, size: 35),
          //           SizedBox(width: 80,),
          //           Icon(Icons.calendar_month_outlined, size: 35),
          //           SizedBox(width: 80,),
          //           Icon(Icons.menu, size: 35),
          //           SizedBox(width: 80,),
          //           Icon(Icons.person, size: 35),
          //         ],
          //       )
          //     )
          //   ],
          // ),
        ],
      ),
    );
  }
}