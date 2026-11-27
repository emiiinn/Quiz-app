import 'package:quiz/constants/constants.dart';

class NavigatorPage extends StatefulWidget {
  const NavigatorPage({super.key});

  @override
  State<NavigatorPage> createState() => _NavigatorPageState();
}

class _NavigatorPageState extends State<NavigatorPage> {
  late Future<List<Map<String, dynamic>>> _finalMapList;

  @override
  void initState() {
    super.initState();

    _finalMapList = getFinalMapList();
  }

  Future<List<Map<String, dynamic>>> getFinalMapList() async {
    List<Map<String, dynamic>> MapList = [];

    QuerySnapshot quizzesCollection = await FirebaseFirestore.instance
        .collection('quizzes')
        .get();

    for (var doc in quizzesCollection.docs) {
      Map<String, dynamic> oneOfMap = doc.data() as Map<String, dynamic>;
      MapList.add(oneOfMap);
    }
    return MapList;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: _finalMapList,

        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(),
            ); // buraya yüklenme ekranı koyabilirim
          }
          if (snapshot.hasError) {
            return Text(snapshot.error.toString());
          }
          if (snapshot.hasData) {
            return MyHomePage(data: snapshot.data);
          } else {
            return Text('unknown error');
          }
        },
      ),
    );
  }
}
