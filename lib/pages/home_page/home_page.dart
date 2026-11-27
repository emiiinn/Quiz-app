import 'dart:developer';

import 'package:quiz/constants/constants.dart';

class MyHomePage extends StatefulWidget {
  final List<Map<String, dynamic>> data;
  const MyHomePage({super.key, required this.data});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool pressed =
      false; //herhangi bir butona basıldı mı?  buna gerek olmayabilir!!!
  int pressedQuiz = -1; // hangi kutuya basıldı

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 134, 178, 227),
      appBar: AppBar(
        centerTitle: true,
        title: Text('quizzes'),
        backgroundColor: Colors.transparent,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: ListView.builder(
              padding: EdgeInsets.only(left: 10, right: 10, bottom: 50),
              itemExtent: 120,
              itemCount: widget.data.length,
              itemBuilder: (BuildContext context, int index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (pressedQuiz != index) {
                        pressedQuiz = index;
                      } else {
                        pressedQuiz = -1;
                      }
                      log('$index basıldı');
                    });
                  },
                  child: Container(
                    // padding: EdgeInsets.symmetric(horizontal: 20),
                    alignment: Alignment.topCenter,
                    margin: EdgeInsets.symmetric(vertical: 15),
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      border: Border.all(
                        width: 5,
                        color: pressedQuiz == index
                            ? Colors.deepPurple
                            : Colors.black,
                      ),
                      /*boxShadow: [
                        BoxShadow(
                          blurRadius: 10,
                          spreadRadius: 10,
                          color: Colors.deepPurple.withAlpha(100),
                          blurStyle: BlurStyle.normal,
                        ),
                      ],*/
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          flex: 1,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              //quiz resmi gelecek
                              Container(
                                height: 50,
                                width: 50,
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  border: Border.all(width: 2),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Center(
                            child: Text(widget.data[index]['title']),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // rank soru sayısı zorluk gelecek
                              Icon(Icons.analytics),
                              Icon(Icons.leaderboard),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: GestureDetector(
              onTap: () {
                if (pressedQuiz != -1) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GetQuiz(
                        documentId: widget.data[pressedQuiz]['id'],
                        title: widget.data[pressedQuiz]['title'],
                      ),
                    ),
                  );
                  log('başla butonu');
                }
              },
              child: Container(
                alignment: Alignment.center,
                height: 100,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: pressedQuiz == -1
                      ? Colors.orange.withAlpha(150)
                      : Colors.orange,
                ),
                child: Text(
                  'başla',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: pressedQuiz == -1
                        ? FontWeight.w300
                        : FontWeight.bold,
                    color: pressedQuiz == -1 ? Colors.white : Colors.white70,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
