import 'package:quiz/constants/constants.dart';
import 'package:quiz/pages/quiz_page/quiz_page.dart';

class GetQuiz extends StatefulWidget {
  final String documentId;
  final String title;
  const GetQuiz({super.key, required this.documentId, required this.title});

  @override
  State<GetQuiz> createState() => _GetQuizState();
}

class _GetQuizState extends State<GetQuiz> {
  late Future<List<Map<String, dynamic>>> _questions;

  @override
  void initState() {
    super.initState();
    _questions = getQuestions();
  }

  Future<List<Map<String, dynamic>>> getQuestions() async {
    // sadece quizleri getiriyo
    List<Map<String, dynamic>> MapList = [];

    QuerySnapshot quizCollection = await FirebaseFirestore.instance
        .collection('quizzes')
        .doc(widget.documentId)
        .collection('questions')
        .orderBy('order', descending: false)
        .get();
    for (var doc in quizCollection.docs) {
      Map<String, dynamic> oneMap = doc.data() as Map<String, dynamic>;
      MapList.add(oneMap);
    }
    return MapList;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: _questions,

        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Text(snapshot.error.toString());
          }
          if (snapshot.hasData) {
            return MyQuizPage(data: snapshot.data, title: widget.title);
          }
          return Text('unknown error');
        },
      ),
    );
  }
}
