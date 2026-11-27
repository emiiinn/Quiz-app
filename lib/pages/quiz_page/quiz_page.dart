import 'package:quiz/constants/constants.dart';

class MyQuizPage extends StatefulWidget {
  final List<Map<String, dynamic>> data;
  final String title;
  const MyQuizPage({super.key, required this.data, required this.title});

  @override
  State<MyQuizPage> createState() => _MyQuizPageState();
}

class _MyQuizPageState extends State<MyQuizPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/nature.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          elevation: 0,
          title: Text(
            widget.title,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              iconSize: 28,
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => NavigatorPage()),
                );
              },
              icon: Icon(Icons.home),
            ),
            SizedBox(width: 10),
          ],

          backgroundColor: Colors.black.withOpacity(0.4),
        ),
        body: QuizPageBody(data: widget.data),
      ),
    );
  }
}

class QuizPageBody extends StatefulWidget {
  final List<Map<String, dynamic>> data;
  const QuizPageBody({super.key, required this.data});

  @override
  State<QuizPageBody> createState() => _QuizPageBodyState();
}

class _QuizPageBodyState extends State<QuizPageBody> {
  int currentQuestion = 0;
  int pressedButon = -1;
  int trueAnswerCt = 0;
  late final int numberOfQuestions;

  @override
  void initState() {
    super.initState();
    numberOfQuestions = widget.data.length;
  }

  List<Color> boxColors = [
    Color(boxColorList[0]),
    Color(boxColorList[1]),
    Color(boxColorList[2]),
    Color(boxColorList[3]),
  ];
  void restart() {
    currentQuestion = 0;
    pressedButon = -1;
    trueAnswerCt = 0;
  }

  void result() {
    showDialog(
      barrierColor: Colors.black.withAlpha(200),
      barrierDismissible: false,
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: Color(0xFF2D1B3D),
          title: Text('sonuç', style: TextStyle(color: Colors.white)),
          content: Text(
            '$trueAnswerCt/$numberOfQuestions',
            style: TextStyle(color: Colors.white),
          ),
          actions: [
            // yanlışları göster butonu eklenecek
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        WrongAnswersPage(data: wrongQuestions),
                  ),
                );
              },
              child: Text('Yanlışlarım'),
            ),

            //anasayfaya dön butonu eklenecek
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => NavigatorPage()),
                ); // her defasında backendden veri çekiyo bunu optimize etmeliyim
              },
              child: Icon(Icons.home),
            ),

            //yeniden butonu
            ElevatedButton(
              onPressed: () {
                setState(() {
                  restart();
                });
                Navigator.pop(context);
              },
              child: Text('yeniden'),
            ),
          ],
        );
      },
    );
  }

  List<Map<String, dynamic>> wrongQuestions =
      []; // wrong answers page göndereceğim data

  void addWrongQuestions(Map<String, dynamic> wrongOne, int sellectedQuestion) {
    // burda da dataya widget ile ulaşışıyor
    wrongOne['sellected'] = sellectedQuestion;
    wrongQuestions.add(wrongOne);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 15),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(30)),
            color: Color(myappbarColor),
          ),
          child: Text(
            'soru ${currentQuestion + 1}',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        SizedBox(height: 20),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Container(
            padding: EdgeInsets.all(20),
            alignment: Alignment.centerRight,
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 17, 1, 87).withAlpha(150),
              borderRadius: BorderRadius.all(Radius.circular(20)),
              border: Border.all(width: 2, color: Colors.white54),
              boxShadow: [
                BoxShadow(
                  spreadRadius: 2,
                  blurRadius: 15,
                  color: Color.fromARGB(255, 17, 1, 87),
                  blurStyle: BlurStyle.outer,
                ),
              ],
            ),
            child: Text(
              widget.data[currentQuestion]['question'],
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
        ),

        GridView.builder(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            childAspectRatio: 1.2,
          ),
          itemCount: 4,
          itemBuilder: (BuildContext context, int index) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  pressedButon = index;
                });
              },
              child: Container(
                //  padding: EdgeInsets.symmetric(horizontal: 20),
                alignment: Alignment.center,

                decoration: BoxDecoration(
                  color: pressedButon == index
                      ? const Color(myappbarColor)
                      : boxColors[index], // kutu renkleri
                  borderRadius: BorderRadius.all(Radius.circular(30)),
                  border: Border.all(
                    color: pressedButon == index
                        ? Color(pressedButonBorderColor).withOpacity(0.5)
                        : Color(boxBorderColor),
                    width: pressedButon == index ? 4 : 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(myappbarColor),
                      blurRadius: 5,
                      spreadRadius: 2,
                      blurStyle: BlurStyle.normal,
                    ),
                  ],
                ),
                child: Text(
                  textAlign: TextAlign.center,
                  widget.data[currentQuestion]['options'][index],
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            );
          },
        ),
        Spacer(),

        Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              fixedSize: Size(250, 70),
              backgroundColor: const Color(myappbarColor),
            ),
            onPressed: () {
              setState(() {
                if (pressedButon != -1) {
                  if (pressedButon ==
                      widget.data[currentQuestion]['correctAnswer']) {
                    trueAnswerCt++;
                  } else {
                    addWrongQuestions(
                      widget.data[currentQuestion],
                      pressedButon,
                    );
                  }
                  pressedButon = -1;
                  if (currentQuestion + 1 == numberOfQuestions) {
                    result();
                  } else {
                    currentQuestion++;
                  }
                }
              });
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  currentQuestion + 1 == numberOfQuestions
                      ? 'bitir'
                      : 'Sıradaki soru',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: 10),
                Icon(
                  currentQuestion + 1 == numberOfQuestions
                      ? Icons.check_circle
                      : Icons.navigate_next,
                  color: Colors.white,
                  size: 30,
                  fontWeight: FontWeight.bold,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
