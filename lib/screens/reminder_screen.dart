import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';


class ReminderScreen extends StatelessWidget {

  const ReminderScreen({super.key});


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Container(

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

          child: Padding(

            padding: const EdgeInsets.all(20),


            child: Column(

              children: [


                Lottie.asset(

                  'assets/animations/clock.json',

                  height: 150,

                ),



                const Text(

                  "Reminder",

                  style: TextStyle(

                    color: Colors.white,

                    fontSize: 32,

                    fontWeight: FontWeight.bold,

                  ),

                ),



                const SizedBox(height:30),



                TextField(

                  decoration: InputDecoration(

                    hintText: "Reminder Title",

                    filled: true,

                    fillColor: Colors.white.withOpacity(0.25),

                    border: OutlineInputBorder(

                      borderRadius: BorderRadius.circular(20),

                      borderSide: BorderSide.none,

                    ),

                  ),

                ),



                const SizedBox(height:15),



                TextField(

                  decoration: InputDecoration(

                    hintText: "Description",

                    filled: true,

                    fillColor: Colors.white.withOpacity(0.25),

                    border: OutlineInputBorder(

                      borderRadius: BorderRadius.circular(20),

                      borderSide: BorderSide.none,

                    ),

                  ),

                ),



                const SizedBox(height:15),



                TextField(

                  decoration: InputDecoration(

                    hintText: "Reminder Time",

                    filled: true,

                    fillColor: Colors.white.withOpacity(0.25),

                    border: OutlineInputBorder(

                      borderRadius: BorderRadius.circular(20),

                      borderSide: BorderSide.none,

                    ),

                  ),

                ),



                const SizedBox(height:25),



                ElevatedButton(

                  onPressed: (){


                    Navigator.pop(context);


                  },


                  child: const Text(

                    "Save Reminder",

                  ),

                )


              ],

            ),

          ),

        ),

      ),

    );

  }

}