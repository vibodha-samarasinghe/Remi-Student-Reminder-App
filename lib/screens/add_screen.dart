import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'assignment_screen.dart';
import 'exam_screen.dart';
import 'presentation_screen.dart';
import 'event_screen.dart';
import 'reminder_screen.dart';
import 'notes_screen.dart';


class AddScreen extends StatelessWidget {

  const AddScreen({super.key});


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SizedBox.expand(

        child: Container(

          decoration: const BoxDecoration(

            gradient: LinearGradient(

              colors: [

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

              physics: const BouncingScrollPhysics(),

              padding: const EdgeInsets.all(20),


              child: Column(

                children: [


                  const SizedBox(height: 10),



                  const Text(

                    "Create New",

                    style: TextStyle(

                      fontSize: 32,

                      color: Colors.white,

                      fontWeight: FontWeight.bold,

                    ),

                  ),



                  const SizedBox(height: 10),



                  const Text(

                    "Choose what you want to add",

                    style: TextStyle(

                      color: Colors.white70,

                      fontSize: 16,

                    ),

                  ),



                  const SizedBox(height: 30),



                  addButton(

                    context,

                    "Assignment",

                    "assets/animations/assignment.json",

                    const AssignmentScreen(),

                  ),



                  addButton(

                    context,

                    "Exam",

                    "assets/animations/exam.json",

                    const ExamScreen(),

                  ),



                  addButton(

                    context,

                    "Presentation",

                    "assets/animations/presentation.json",

                    const PresentationScreen(),

                  ),



                  addButton(

                    context,

                    "Campus Event",

                    "assets/animations/event.json",

                    const EventScreen(),

                  ),



                  addButton(

                    context,

                    "Reminder",

                    "assets/animations/clock.json",

                    const ReminderScreen(),

                  ),



                  addButton(

                    context,

                    "Note",

                    "assets/animations/note.json",

                    const NotesScreen(),

                  ),



                  const SizedBox(height: 20),


                ],

              ),

            ),

          ),

        ),

      ),

    );

  }





  Widget addButton(

      BuildContext context,

      String title,

      String animation,

      Widget page,

      ) {


    return Padding(

      padding: const EdgeInsets.only(bottom: 15),


      child: GestureDetector(


        onTap: () {


          Navigator.push(

            context,

            MaterialPageRoute(

              builder: (_) => page,

            ),

          );


        },


        child: Container(


          padding: const EdgeInsets.all(15),


          decoration: BoxDecoration(


            color: Colors.white.withOpacity(0.12),


            borderRadius: BorderRadius.circular(25),



            border: Border.all(


              color: Colors.white.withOpacity(0.3),


            ),


          ),



          child: Row(


            children: [



              Lottie.asset(


                animation,


                height: 55,


                width: 55,


                repeat: false,


              ),



              const SizedBox(width: 20),



              Expanded(


                child: Text(


                  title,


                  style: const TextStyle(


                    color: Colors.white,


                    fontSize: 22,


                    fontWeight: FontWeight.bold,


                  ),


                ),


              ),



              const Icon(


                Icons.arrow_forward_ios,


                color: Colors.white,


                size: 18,


              ),


            ],


          ),


        ),


      ),


    );

  }

}