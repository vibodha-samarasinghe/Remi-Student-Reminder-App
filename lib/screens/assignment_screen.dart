import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/assignment_model.dart';
import '../models/reminder_model.dart';
import '../services/notification_service.dart';


class AssignmentScreen extends StatefulWidget {

  const AssignmentScreen({super.key});


  @override
  State<AssignmentScreen> createState() =>
      _AssignmentScreenState();

}



class _AssignmentScreenState extends State<AssignmentScreen> {


  final titleController = TextEditingController();

  final subjectController = TextEditingController();


  DateTime? selectedDate;


  int reminderMinutes = 15;


  List<AssignmentModel> assignments = [];



  @override
  void initState() {

    super.initState();

    loadAssignments();

  }





  Future<void> loadAssignments() async {


    final prefs = 
        await SharedPreferences.getInstance();



    String? data = 
        prefs.getString("assignments");



    if(data != null){


      List list = jsonDecode(data);



      setState((){


        assignments = list

            .map(

              (item) => 
                  AssignmentModel.fromJson(item)

            )

            .toList();


      });


    }


  }






  Future<void> saveAssignments() async {


    final prefs = 
        await SharedPreferences.getInstance();



    await prefs.setString(

      "assignments",

      jsonEncode(

        assignments

            .map(

              (e)=>e.toJson()

            )

            .toList(),

      ),

    );


  }






  Future<void> pickDate() async {


    DateTime? date = await showDatePicker(

      context: context,

      firstDate: DateTime.now(),

      lastDate: DateTime(2030),

      initialDate: DateTime.now(),

    );



    if(date != null){


      setState((){

        selectedDate = date;

      });


    }


  }






  void addAssignment(){


    if(

      titleController.text.isEmpty ||

      subjectController.text.isEmpty ||

      selectedDate == null

    ){

      return;

    }





    AssignmentModel newAssignment = AssignmentModel(

      title: titleController.text,

      subject: subjectController.text,

      dueDate: selectedDate!,

      reminderMinutes: reminderMinutes,

    );





    setState((){


      assignments.add(newAssignment);


    });





    saveAssignments();





    NotificationService.scheduleReminder(

      ReminderModel(

        title: newAssignment.title,

        type: "Assignment",

        dateTime: newAssignment.dueDate,

        reminderMinutes: newAssignment.reminderMinutes,

      ),

    );





    titleController.clear();

    subjectController.clear();


  }






  void deleteAssignment(int index){


    showDialog(

      context: context,

      builder:(context){


        return AlertDialog(


          title: const Text(

            "Delete Assignment?"

          ),



          content: const Text(

            "This assignment will be removed."

          ),



          actions:[



            TextButton(

              onPressed:(){

                Navigator.pop(context);

              },

              child: const Text(

                "Cancel"

              ),

            ),





            TextButton(

              onPressed:(){


                setState((){


                  assignments.removeAt(index);


                });



                saveAssignments();


                Navigator.pop(context);


              },

              child: const Text(

                "Delete"

              ),

            ),



          ],


        );


      },

    );


  }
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


              padding: const EdgeInsets.all(20),



              child: Column(


                mainAxisSize: MainAxisSize.min,


                children: [



                  Lottie.asset(

                    "assets/animations/assignment.json",

                    height:180,

                  ),





                  const Text(

                    "Assignments",

                    style: TextStyle(

                      color: Colors.white,

                      fontSize:30,

                      fontWeight:FontWeight.bold,

                    ),

                  ),





                  const SizedBox(height:20),





                  inputBox(

                    titleController,

                    "Assignment Title",

                  ),





                  const SizedBox(height:15),





                  inputBox(

                    subjectController,

                    "Subject",

                  ),





                  const SizedBox(height:15),





                  ElevatedButton(


                    onPressed: pickDate,


                    child: Text(


                      selectedDate == null

                      ?

                      "Select Due Date"

                      :

                      "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",


                    ),


                  ),





                  const SizedBox(height:15),






                  DropdownButton<int>(


                    value: reminderMinutes,


                    dropdownColor: Colors.white,



                    items: const [


                      DropdownMenuItem(

                        value:15,

                        child: Text(

                          "15 Minutes Before"

                        ),

                      ),



                      DropdownMenuItem(

                        value:5,

                        child: Text(

                          "5 Minutes Before"

                        ),

                      ),



                    ],





                    onChanged:(value){


                      setState((){


                        reminderMinutes = value!;


                      });


                    },



                  ),






                  const SizedBox(height:15),






                  ElevatedButton(


                    onPressed:addAssignment,


                    child: const Text(

                      "Save Assignment"

                    ),


                  ),





                  const SizedBox(height:25),






                  ...assignments.asMap().entries.map((entry){



                    int index = entry.key;


                    AssignmentModel item = entry.value;




                    return Container(


                      margin: const EdgeInsets.only(bottom:15),



                      padding: const EdgeInsets.all(15),



                      decoration: BoxDecoration(


                        color: Colors.white.withOpacity(0.20),


                        borderRadius: BorderRadius.circular(25),



                      ),





                      child: Row(


                        children: [



                          Expanded(


                            child: Column(


                              crossAxisAlignment:

                              CrossAxisAlignment.start,



                              children:[



                                Text(

                                  item.title,

                                  style: const TextStyle(

                                    color: Colors.white,

                                    fontSize:20,

                                    fontWeight:FontWeight.bold,

                                  ),

                                ),





                                Text(

                                  item.subject,

                                  style: const TextStyle(

                                    color: Colors.white70,

                                  ),

                                ),





                                Text(

                                  "Reminder: ${item.reminderMinutes} minutes before",

                                  style: const TextStyle(

                                    color: Colors.white70,

                                  ),

                                ),




                              ],

                            ),

                          ),





                          IconButton(


                            icon: const Icon(

                              Icons.delete,

                              color: Colors.red,

                            ),



                            onPressed:(){


                              deleteAssignment(index);


                            },

                          ),



                        ],

                      ),



                    );


                  }),



                ],

              ),


            ),


          ),


        ),


      ),


    );

  }
    Widget inputBox(

    TextEditingController controller,

    String hint,

  ){

    return TextField(


      controller: controller,



      decoration: InputDecoration(



        hintText: hint,



        hintStyle: const TextStyle(

          color: Colors.white70,

        ),



        filled: true,



        fillColor:

          Colors.white.withOpacity(0.25),




        border: OutlineInputBorder(



          borderRadius:

            BorderRadius.circular(20),




          borderSide:

            BorderSide.none,



        ),


      ),


    );


  }



}