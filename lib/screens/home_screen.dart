import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'assignment_screen.dart';
import 'exam_screen.dart';
import 'presentation_screen.dart';
import 'event_screen.dart';
import 'notes_screen.dart';
import 'calendar_screen.dart';



class UserService {

  static Future<String> getUserName() async {

    return "Student";

  }

}





class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});


  @override
  State<HomeScreen> createState() => _HomeScreenState();

}




class _HomeScreenState extends State<HomeScreen> {


  String userName = "Student";


  List<String> todayReminders = [];





  @override
  void initState(){

    super.initState();

    loadUserName();

    loadTodayReminders();

  }





  void loadUserName() async {


    final name = await UserService.getUserName();


    setState((){

      userName = name;

    });


  }







  Future<void> loadTodayReminders() async {


    final prefs = await SharedPreferences.getInstance();


    List<String> reminders = [];




    // Assignment

    String? assignments = prefs.getString("assignments");


    if(assignments != null){


      List data = jsonDecode(assignments);



      for(var item in data){


        DateTime date =
        DateTime.parse(item["dueDate"]);



        if(date.day == DateTime.now().day &&
            date.month == DateTime.now().month &&
            date.year == DateTime.now().year){



          reminders.add(

              "Assignment : ${item["title"]}"

          );


        }


      }


    }







    // Events

    String? events = prefs.getString("events");


    if(events != null){


      List data = jsonDecode(events);



      for(var item in data){


        DateTime date =
        DateTime.parse(item["eventDate"]);



        if(date.day == DateTime.now().day &&
            date.month == DateTime.now().month &&
            date.year == DateTime.now().year){



          reminders.add(

              "Event : ${item["title"]}"

          );


        }


      }


    }







    // Presentations

    String? presentations =
    prefs.getString("presentations");



    if(presentations != null){


      List data = jsonDecode(presentations);



      for(var item in data){


        DateTime date =
        DateTime.parse(item["presentationDate"]);



        if(date.day == DateTime.now().day &&
            date.month == DateTime.now().month &&
            date.year == DateTime.now().year){



          reminders.add(

              "Presentation : ${item["title"]}"

          );


        }


      }


    }







    // Exams

    String? exams =
    prefs.getString("exams");



    if(exams != null){


      List data = jsonDecode(exams);



      for(var item in data){


        DateTime date =
        DateTime.parse(item["examDate"]);



        if(date.day == DateTime.now().day &&
            date.month == DateTime.now().month &&
            date.year == DateTime.now().year){



          reminders.add(

              "Exam : ${item["subject"]}"

          );


        }


      }


    }






    setState((){


      todayReminders = reminders;


    });


  }
    String getGreeting(){

    final hour = DateTime.now().hour;


    if(hour >= 5 && hour < 12){

      return "Good Morning";

    }
    else if(hour >= 12 && hour < 17){

      return "Good Afternoon";

    }
    else if(hour >= 17 && hour < 21){

      return "Good Evening";

    }
    else{

      return "Good Night";

    }

  }







  @override
  Widget build(BuildContext context) {


    return Scaffold(

      body: Container(

        decoration: const BoxDecoration(

          gradient: LinearGradient(

            colors:[

              Color(0xffffe082),
              Color(0xff7dd3fc),
              Color(0xff1e3a8a),

            ],

            begin: Alignment.topLeft,

            end: Alignment.bottomRight,

          ),

        ),



        child: SafeArea(

          child: SingleChildScrollView(

            padding: const EdgeInsets.all(20),


            child: Column(

              children:[



                Lottie.asset(

                  "assets/animations/remi.json",

                  height:170,

                ),




                Text(

                  "${getGreeting()} $userName 👋",

                  style: const TextStyle(

                    color:Colors.white,

                    fontSize:26,

                    fontWeight:FontWeight.bold,

                  ),

                ),




                const SizedBox(height:5),





                const Text(

                  "Your Smart Student Planner",

                  style:TextStyle(

                    color:Colors.white70,

                    fontSize:16,

                  ),

                ),





                const SizedBox(height:25),





                reminderCard(),





                const SizedBox(height:20),





                Row(

                  children:[

                    Expanded(

                      child:smallCard("Assignments"),

                    ),


                    const SizedBox(width:15),


                    Expanded(

                      child:smallCard("Exams"),

                    ),

                  ],

                ),





                const SizedBox(height:15),





                Row(

                  children:[

                    Expanded(

                      child:smallCard("Presentations"),

                    ),


                    const SizedBox(width:15),


                    Expanded(

                      child:smallCard("Events"),

                    ),

                  ],

                ),





                const SizedBox(height:15),





                Row(

                  children:[

                    Expanded(

                      child:smallCard("Notes"),

                    ),


                    const SizedBox(width:15),


                    Expanded(

                      child:smallCard("Calendar"),

                    ),

                  ],

                ),



              ],

            ),

          ),

        ),

      ),

    );

  }







  Widget reminderCard(){


    return glassCard(

      child:Column(

        crossAxisAlignment:CrossAxisAlignment.start,


        children:[



          const Row(

            children:[


              Icon(

                Icons.notifications,

                color:Colors.white,

                size:40,

              ),



              SizedBox(width:10),



              Text(

                "Today's Reminder",

                style:TextStyle(

                  color:Colors.white,

                  fontSize:20,

                  fontWeight:FontWeight.bold,

                ),

              ),



            ],

          ),





          const SizedBox(height:15),





          if(todayReminders.isEmpty)

            const Text(

              "No reminders today",

              style:TextStyle(

                color:Colors.white70,

              ),

            )

          else

            ...todayReminders.map(

              (item)=>Padding(

                padding:const EdgeInsets.only(bottom:8),

                child:Text(

                  "• $item",

                  style:const TextStyle(

                    color:Colors.white,

                    fontSize:16,

                  ),

                ),

              ),

            ),


        ],

      ),

    );


  }
    Widget smallCard(String title){


    return GestureDetector(


      onTap:(){



        if(title == "Assignments"){


          Navigator.push(

            context,

            MaterialPageRoute(

              builder:(_)=>const AssignmentScreen(),

            ),

          );


        }




        else if(title == "Exams"){


          Navigator.push(

            context,

            MaterialPageRoute(

              builder:(_)=>const ExamScreen(),

            ),

          );


        }




        else if(title == "Presentations"){


          Navigator.push(

            context,

            MaterialPageRoute(

              builder:(_)=>const PresentationScreen(),

            ),

          );


        }





        else if(title == "Events"){


          Navigator.push(

            context,

            MaterialPageRoute(

              builder:(_)=>const EventScreen(),

            ),

          );


        }





        else if(title == "Notes"){


          Navigator.push(

            context,

            MaterialPageRoute(

              builder:(_)=>const NotesScreen(),

            ),

          );


        }





        else if(title == "Calendar"){


          Navigator.push(

            context,

            MaterialPageRoute(

              builder:(_)=>const CalendarScreen(),

            ),

          );


        }



      },




      child:SizedBox(


        height:120,



        child:glassCard(


          child:Column(


            mainAxisAlignment:

            MainAxisAlignment.center,



            children:[



              Icon(

                getIcon(title),

                color:Colors.white,

                size:45,

              ),




              const SizedBox(height:10),





              Text(

                title,

                style:const TextStyle(

                  color:Colors.white,

                  fontSize:16,

                  fontWeight:FontWeight.bold,

                ),

              ),


            ],


          ),


        ),


      ),



    );


  }







  IconData getIcon(String title){


    switch(title){


      case "Assignments":

        return Icons.assignment;


      case "Exams":

        return Icons.school;


      case "Presentations":

        return Icons.present_to_all;


      case "Events":

        return Icons.event;


      case "Notes":

        return Icons.note;


      case "Calendar":

        return Icons.calendar_month;


      default:

        return Icons.task;


    }


  }







  Widget glassCard({required Widget child}){


    return Container(

      padding:

      const EdgeInsets.all(15),



      decoration:BoxDecoration(


        color:

        Colors.white.withOpacity(0.12),



        borderRadius:

        BorderRadius.circular(25),



        border:Border.all(

          color:

          Colors.white.withOpacity(0.3),

        ),


      ),



      child:child,

    );


  }



}