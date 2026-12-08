class PresentationModel {


  String title;

  String subject;

  DateTime presentationDate;

  int reminderMinutes;



  PresentationModel({

    required this.title,

    required this.subject,

    required this.presentationDate,

    required this.reminderMinutes,

  });





  Map<String, dynamic> toJson(){


    return {

      "title": title,

      "subject": subject,

      "presentationDate": presentationDate.toIso8601String(),

      "reminderMinutes": reminderMinutes,

    };


  }






  factory PresentationModel.fromJson(
      Map<String, dynamic> json
      ){


    return PresentationModel(

      title: json["title"],

      subject: json["subject"],

      presentationDate: DateTime.parse(

        json["presentationDate"]

      ),

      reminderMinutes: json["reminderMinutes"],

    );


  }


}