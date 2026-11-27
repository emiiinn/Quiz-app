import 'package:quiz/constants/constants.dart';

class WrongAnswersPage extends StatefulWidget {
  final List<Map<String, dynamic>> data;
  const WrongAnswersPage({super.key, required this.data});

  @override
  State<WrongAnswersPage> createState() => _WrongAnswersPageState();
}

class _WrongAnswersPageState extends State<WrongAnswersPage> {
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
            'quiz',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,

          backgroundColor: Colors.black.withOpacity(0.4),
        ),
        body: WrongAnswersPageBody(data: widget.data),
      ),
    );
  }
}

class WrongAnswersPageBody extends StatefulWidget {
  final List<Map<String, dynamic>> data;
  const WrongAnswersPageBody({super.key, required this.data});

  @override
  State<WrongAnswersPageBody> createState() => _WrongAnswersPageBodyState();
}

class _WrongAnswersPageBodyState extends State<WrongAnswersPageBody> {
  int currentQuestion = 0;

  List<Color> boxColors = [
    Color(boxColorList[0]),
    Color(boxColorList[1]),
    Color(boxColorList[2]),
    Color(boxColorList[3]),
  ];
  BoxDecoration myBoxDecoration(int index) {
    // 1. Durum: Kullanıcının seçtiği YANLIŞ cevap
    if (widget.data[currentQuestion]['sellected'] == index &&
        widget.data[currentQuestion]['correctAnswer'] != index) {
      return BoxDecoration(
        color: const Color(
          0xFFD32F2F,
        ).withOpacity(0.9), // Daha tok, göze batmayan bir kırmızı
        borderRadius: const BorderRadius.all(Radius.circular(30)),
        border: Border.all(color: Colors.redAccent, width: 2.5),
        boxShadow: [
          BoxShadow(
            color: Colors.redAccent.withOpacity(
              0.5,
            ), // Yumuşak bir parlama (glow) efekti
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      );
    }
    // 2. Durum: Gerçek DOĞRU cevap
    else if (widget.data[currentQuestion]['correctAnswer'] == index) {
      return BoxDecoration(
        color: const Color(
          0xFF388E3C,
        ).withOpacity(0.9), // Doğa temasına uygun tok bir yeşil
        borderRadius: const BorderRadius.all(Radius.circular(30)),
        border: Border.all(color: Colors.greenAccent, width: 2.5),
        boxShadow: [
          BoxShadow(
            color: Colors.greenAccent.withOpacity(0.5),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      );
    }
    // 3. Durum: Seçilmemiş, normal kutular
    else {
      return BoxDecoration(
        color: boxColors[index].withOpacity(
          0.85,
        ), // Arkaplanı hafif göstererek derinlik katar
        borderRadius: const BorderRadius.all(Radius.circular(30)),
        border: Border.all(color: Color(boxBorderColor), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(myappbarColor).withOpacity(0.5),
            blurRadius: 8,
            spreadRadius: 0,
            offset: const Offset(
              0,
              4,
            ), // Gölgeyi sadece aşağı doğru vererek daha doğal bir 3D hissi yaratır
          ),
        ],
      );
    }
  }

  Widget myNavButon({
    required IconData icon,
    required String label,
    required VoidCallback? onPressed,
    required bool isDisabled,
  }) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: isDisabled ? 0.6 : 1,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(28),
          onTap: onPressed,
          child: Ink(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              color: Color(myappbarColor).withOpacity(0.7),
              border: Border.all(color: Color(boxBorderColor), width: 1.8),
              boxShadow: [
                BoxShadow(
                  color: Color(myappbarColor).withOpacity(0.45),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [Icon(icon, size: 28, color: Colors.white)],
            ),
          ),
        ),
      ),
    );
  }

  Widget myPrewButon() {
    final isFirst = currentQuestion == 0;
    return myNavButon(
      icon: Icons.navigate_before_rounded,
      label: 'PREW',
      isDisabled: isFirst,
      onPressed: isFirst
          ? null
          : () {
              setState(() {
                currentQuestion--;
              });
            },
    );
  }

  Widget myNextButon() {
    final isLast = currentQuestion >= widget.data.length - 1;
    return myNavButon(
      icon: Icons.navigate_next_rounded,
      label: 'NEXT',
      isDisabled: isLast,
      onPressed: isLast
          ? null
          : () {
              setState(() {
                currentQuestion++;
              });
            },
    );
  }

  Widget myHomeButon() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        fixedSize: const Size(170, 64),
        backgroundColor: const Color(myappbarColor),
        side: BorderSide(color: Color(boxBorderColor), width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        elevation: 8,
      ),
      onPressed: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => NavigatorPage()),
        );
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.home_rounded, color: Colors.white, size: 34),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.data.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'yanlış cevap yok.',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                fixedSize: const Size(170, 64),
                backgroundColor: const Color(myappbarColor),
                side: BorderSide(color: Color(boxBorderColor), width: 2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 8,
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => NavigatorPage()),
                );
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.home_rounded, color: Colors.white, size: 34),
                ],
              ),
            ),
          ],
        ),
      );
    }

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
            'soru ${widget.data[currentQuestion]['order']}',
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
            return Container(
              // burda kaldım en son
              alignment: Alignment.center,

              decoration: myBoxDecoration(index), // kutu renklerii!!!
              child: Text(
                textAlign: TextAlign.center,
                widget.data[currentQuestion]['options'][index], // buraya
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            );
          },
        ),
        Spacer(),

        Padding(
          padding: const EdgeInsets.only(left: 16, right: 16, bottom: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [myPrewButon(), myHomeButon(), myNextButon()],
          ),
        ),
      ],
    );
  }
}
