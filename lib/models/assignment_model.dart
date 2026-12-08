class AssignmentModel {

  String title;

  String subject;

  DateTime dueDate;

  int reminderMinutes;



  AssignmentModel({

    required this.title,

    required this.subject,

    required this.dueDate,

    required this.reminderMinutes,

  });



  Map<String, dynamic> toJson(){

    return {

      "title": title,

      "subject": subject,

      "dueDate": dueDate.toIso8601String(),

      "reminderMinutes": reminderMinutes,

    };

  }




  factory AssignmentModel.fromJson(
      Map<String, dynamic> json){

    return AssignmentModel(

      title: json["title"],

      subject: json["subject"],

      dueDate:
          DateTime.parse(json["dueDate"]),

      reminderMinutes:
          json["reminderMinutes"],

    );

  }

}