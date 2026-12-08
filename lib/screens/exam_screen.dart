import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/exam_model.dart';
import '../models/reminder_model.dart';
import '../services/notification_service.dart';



class ExamScreen extends StatefulWidget {

  const ExamScreen({super.key});


  @override
  State<ExamScreen> createState() => _ExamScreenState();

}




class _ExamScreenState extends State<ExamScreen> {



  final subjectController = TextEditingController();


  final titleController = TextEditingController();



  DateTime? selectedDate;



  int reminderMinutes = 15;



  List<ExamModel> exams = [];





  @override
  void initState(){

    super.initState();

    loadExams();

  }





  Future<void> loadExams() async {


    final prefs = await SharedPreferences.getInstance();



    String? data = prefs.getString("exams");



    if(data != null){


      List list = jsonDecode(data);



      setState((){


        exams = list

            .map(

              (item)=>ExamModel.fromJson(item)

        )

            .toList();


      });



    }


  }






  Future<void> saveExams() async {


    final prefs = await SharedPreferences.getInstance();



    await prefs.setString(

      "exams",

      jsonEncode(

        exams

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






  void addExam(){



    if(

    titleController.text.isEmpty ||

        subjectController.text.isEmpty ||

        selectedDate == null

    ){

      return;

    }







    ExamModel newExam = ExamModel(


      title: titleController.text,


      subject: subjectController.text,


      examDate: selectedDate!,


      reminderMinutes: reminderMinutes,


    );






    setState((){


      exams.add(newExam);


    });





    saveExams();






    NotificationService.scheduleReminder(


      ReminderModel(

        title: newExam.title,

        type: "Exam",

        dateTime: newExam.examDate,

        reminderMinutes: newExam.reminderMinutes,

      ),

    );





    titleController.clear();

    subjectController.clear();


  }







  void deleteExam(int index){


    setState((){


      exams.removeAt(index);


    });



    saveExams();


  }






  @override
  Widget build(BuildContext context) {


    return Scaffold(



      body: SizedBox.expand(


        child: Container(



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

                    "assets/animations/exam.json",

                    height:150,

                  ),






                  const Text(



                    "Exams",



                    style:TextStyle(

                      color:Colors.white,

                      fontSize:30,

                      fontWeight:FontWeight.bold,

                    ),



                  ),





                  const SizedBox(height:20),





                  inputBox(

                    titleController,

                    "Exam Title",

                  ),





                  const SizedBox(height:15),





                  inputBox(

                    subjectController,

                    "Subject",

                  ),






                  const SizedBox(height:15),






                  ElevatedButton(



                    onPressed:pickDate,



                    child:Text(


                      selectedDate == null

                      ?

                      "Select Exam Date"

                      :

                      "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",



                    ),


                  ),






                  DropdownButton<int>(



                    value: reminderMinutes,



                    items: const [



                      DropdownMenuItem(

                        value:15,

                        child:Text(

                          "15 Minutes Before"

                        ),

                      ),




                      DropdownMenuItem(

                        value:5,

                        child:Text(

                          "5 Minutes Before"

                        ),

                      ),



                    ],



                    onChanged:(value){


                      setState((){


                        reminderMinutes=value!;


                      });



                    },



                  ),







                  ElevatedButton(



                    onPressed:addExam,



                    child:const Text(

                      "Save Exam"

                    ),



                  ),






                  const SizedBox(height:20),






                  ...exams.asMap().entries.map((entry){



                    int index = entry.key;


                    ExamModel item = entry.value;






                    return Container(



                      margin:const EdgeInsets.only(bottom:15),



                      padding:const EdgeInsets.all(15),




                      decoration:BoxDecoration(


                        color:Colors.white.withOpacity(0.20),


                        borderRadius:

                        BorderRadius.circular(25),


                      ),






                      child:Row(



                        children:[



                          Expanded(



                            child:Column(



                              crossAxisAlignment:

                              CrossAxisAlignment.start,



                              children:[



                                Text(

                                  item.title,

                                  style:const TextStyle(

                                    color:Colors.white,

                                    fontSize:20,

                                    fontWeight:FontWeight.bold,

                                  ),

                                ),





                                Text(

                                  item.subject,

                                  style:const TextStyle(

                                    color:Colors.white70,

                                  ),

                                ),




                                Text(

                                  "Reminder: ${item.reminderMinutes} minutes",

                                  style:const TextStyle(

                                    color:Colors.white70,

                                  ),

                                ),



                              ],



                            ),



                          ),





                          IconButton(



                            icon:const Icon(

                              Icons.delete,

                              color:Colors.red,

                            ),



                            onPressed:(){


                              deleteExam(index);


                            },



                          )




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



      controller:controller,



      decoration:InputDecoration(



        hintText:hint,



        filled:true,



        fillColor:Colors.white.withOpacity(0.25),




        border:OutlineInputBorder(



          borderRadius:

          BorderRadius.circular(20),



          borderSide:BorderSide.none,



        ),



      ),


    );


  }



}