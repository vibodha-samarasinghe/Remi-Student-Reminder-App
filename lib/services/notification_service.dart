import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../models/reminder_model.dart';


class NotificationService {


  static final FlutterLocalNotificationsPlugin plugin =
      FlutterLocalNotificationsPlugin();




  static Future<void> initialize() async {


    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings(
          '@mipmap/ic_launcher',
        );



    const InitializationSettings settings =
        InitializationSettings(

          android: androidSettings,

        );



    await plugin.initialize(settings);


  }







  static Future<void> scheduleReminder(

      ReminderModel reminder

  ) async {



    final scheduledTime = reminder.dateTime.subtract(

      Duration(

        minutes: reminder.reminderMinutes,

      ),

    );




    if(scheduledTime.isBefore(DateTime.now())){

      return;

    }







    const AndroidNotificationDetails androidDetails =

        AndroidNotificationDetails(

          'remi_reminder_channel',

          'Remi Reminders',

          channelDescription:
              'Assignment, Exam and Event reminders',


          importance:
              Importance.high,


          priority:
              Priority.high,


        );






    await plugin.zonedSchedule(


      reminder.title.hashCode,



      "🔔 Remi ${reminder.type}",



      "${reminder.title} starts in ${reminder.reminderMinutes} minutes",



      tz.TZDateTime.from(

        scheduledTime,

        tz.local,

      ),




      const NotificationDetails(

        android: androidDetails,

      ),




      androidScheduleMode:

          AndroidScheduleMode.exactAllowWhileIdle,



    );



  }









  static Future<void> cancelReminder(

      int id

  ) async {


    await plugin.cancel(id);


  }








  static Future<void> showCompleteMessage(

      String title

  ) async {



    const AndroidNotificationDetails androidDetails =

        AndroidNotificationDetails(


          'remi_complete_channel',


          'Completed Tasks',


          channelDescription:
              'Task completion messages',



          importance:
              Importance.high,



          priority:
              Priority.high,



        );






    await plugin.show(


      title.hashCode,


      "🎉 Congratulations!",



      "You completed: $title",




      const NotificationDetails(


        android: androidDetails,


      ),



    );



  }



}