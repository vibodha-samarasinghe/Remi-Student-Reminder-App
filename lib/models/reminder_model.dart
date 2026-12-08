class ReminderModel {

  String title;

  String type;

  DateTime dateTime;

  int reminderMinutes;


  ReminderModel({

    required this.title,

    required this.type,

    required this.dateTime,

    required this.reminderMinutes,

  });



  Map<String, dynamic> toJson(){

    return {

      "title": title,

      "type": type,

      "dateTime": dateTime.toIso8601String(),

      "reminderMinutes": reminderMinutes,

    };

  }




  factory ReminderModel.fromJson(
      Map<String, dynamic> json){

    return ReminderModel(

      title: json["title"],

      type: json["type"],

      dateTime:
          DateTime.parse(json["dateTime"]),

      reminderMinutes:
          json["reminderMinutes"],

    );

  }

}