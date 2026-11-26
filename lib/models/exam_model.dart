class Exam {
  String nameSubject;
  DateTime date;
  List<String> rooms;

  Exam ({
    required this.nameSubject,
    required this.date,
    required this.rooms
  });

  // Exam.fromJson (Map<String, dynamic> data) :
  //     nameSubject = data['nameSubject'],
  //     date = data['date'],
  //     rooms = data['rooms'];
  //
  // Map<String, dynamic> toJson () => {
  //   'nameSubject' : nameSubject,
  //   'date' : date,
  //   'rooms' : rooms
  // };
}