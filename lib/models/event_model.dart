class EventModel {

  String title;
  String location;
  DateTime eventDate;
  int reminderMinutes;


  EventModel({

    required this.title,

    required this.location,

    required this.eventDate,

    required this.reminderMinutes,

  });





  Map<String, dynamic> toJson(){

    return {

      "title": title,

      "location": location,

      "eventDate": eventDate.toIso8601String(),

      "reminderMinutes": reminderMinutes,

    };

  }





  factory EventModel.fromJson(Map<String,dynamic> json){

    return EventModel(

      title: json["title"],

      location: json["location"],

      eventDate: DateTime.parse(
        json["eventDate"],
      ),

      reminderMinutes: json["reminderMinutes"],

    );

  }


}