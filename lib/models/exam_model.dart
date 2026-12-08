class ExamModel {


  String title;

  String subject;

  DateTime examDate;

  int reminderMinutes;



  ExamModel({

    required this.title,

    required this.subject,

    required this.examDate,

    required this.reminderMinutes,

  });





  Map<String, dynamic> toJson(){


    return {

      "title": title,

      "subject": subject,

      "examDate": examDate.toIso8601String(),

      "reminderMinutes": reminderMinutes,

    };


  }






  factory ExamModel.fromJson(Map<String, dynamic> json){


    return ExamModel(

      title: json["title"],

      subject: json["subject"],

      examDate: DateTime.parse(

        json["examDate"]

      ),


      reminderMinutes: json["reminderMinutes"],


    );


  }


}