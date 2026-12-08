import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/presentation_model.dart';
import '../models/reminder_model.dart';
import '../services/notification_service.dart';


class PresentationScreen extends StatefulWidget {

  const PresentationScreen({super.key});

  @override
  State<PresentationScreen> createState() =>
      _PresentationScreenState();

}



class _PresentationScreenState extends State<PresentationScreen> {


  final titleController = TextEditingController();

  final subjectController = TextEditingController();


  DateTime? selectedDate;


  int reminderMinutes = 15;


  List<PresentationModel> presentations = [];



  @override
  void initState(){

    super.initState();

    loadPresentations();

  }



  @override
  void dispose(){

    titleController.dispose();

    subjectController.dispose();

    super.dispose();

  }





  Future<void> loadPresentations() async {


    final prefs = await SharedPreferences.getInstance();


    String? data = prefs.getString("presentations");


    if(data != null){


      List list = jsonDecode(data);


      setState((){


        presentations = list

            .map(
              (item)=> PresentationModel.fromJson(item),
        )

            .toList();


      });


    }

  }







  Future<void> savePresentations() async {


    final prefs = await SharedPreferences.getInstance();



    await prefs.setString(

      "presentations",

      jsonEncode(

        presentations

            .map(

              (e)=>e.toJson(),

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

        selectedDate=date;

      });


    }


  }







  void addPresentation(){


    if(titleController.text.isEmpty ||
        subjectController.text.isEmpty ||
        selectedDate == null){

      return;

    }



    PresentationModel item = PresentationModel(

      title:titleController.text,

      subject:subjectController.text,

      presentationDate:selectedDate!,

      reminderMinutes:reminderMinutes,

    );



    setState((){


      presentations.add(item);


    });



    savePresentations();



    NotificationService.scheduleReminder(

      ReminderModel(

        title:item.title,

        type:"Presentation",

        dateTime:item.presentationDate,

        reminderMinutes:item.reminderMinutes,

      ),

    );



    titleController.clear();

    subjectController.clear();


  }






  void deletePresentation(int index){


    setState((){


      presentations.removeAt(index);


    });


    savePresentations();


  }








  @override
  Widget build(BuildContext context){


    return Scaffold(

      body:SizedBox.expand(


        child:Container(


          decoration:const BoxDecoration(

            gradient:LinearGradient(

              colors:[

                Color(0xffffe082),

                Color(0xff7dd3fc),

                Color(0xff1e3a8a),

              ],


              begin:Alignment.topLeft,

              end:Alignment.bottomRight,

            ),

          ),



          child:SafeArea(


            child:SingleChildScrollView(


              padding:const EdgeInsets.all(20),



              child:Column(


                children:[



                  Lottie.asset(

                    "assets/animations/presentation.json",

                    height:180,

                  ),





                  const Text(

                    "Presentations",

                    style:TextStyle(

                      color:Colors.white,

                      fontSize:30,

                      fontWeight:FontWeight.bold,

                    ),

                  ),





                  const SizedBox(height:25),





                  inputBox(

                    titleController,

                    "Presentation Title",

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

                      selectedDate==null

                          ?

                      "Select Date"

                          :

                      "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",

                    ),

                  ),





                  const SizedBox(height:15),




                  DropdownButton<int>(


                    value:reminderMinutes,


                    dropdownColor:Colors.white,


                    items:const[


                      DropdownMenuItem(

                        value:15,

                        child:Text(

                          "15 Minutes Before",

                        ),

                      ),



                      DropdownMenuItem(

                        value:5,

                        child:Text(

                          "5 Minutes Before",

                        ),

                      ),


                    ],



                    onChanged:(value){


                      setState((){


                        reminderMinutes=value!;


                      });


                    },


                  ),





                  const SizedBox(height:15),





                  ElevatedButton(

                    onPressed:addPresentation,

                    child:const Text(

                      "Save Presentation",

                    ),

                  ),





                  const SizedBox(height:25),





                  ...presentations.asMap().entries.map((entry){


                    int index=entry.key;


                    PresentationModel item=entry.value;



                    return Container(


                      margin:const EdgeInsets.only(bottom:15),


                      padding:const EdgeInsets.all(15),



                      decoration:BoxDecoration(


                        color:Colors.white.withOpacity(0.20),


                        borderRadius:BorderRadius.circular(25),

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

                                  "Reminder ${item.reminderMinutes} minutes",

                                  style:const TextStyle(

                                    color:Colors.white70,

                                  ),

                                ),


                              ],

                            ),

                          ),





                          IconButton(

                            onPressed:(){

                              deletePresentation(index);

                            },


                            icon:const Icon(

                              Icons.delete,

                              color:Colors.red,

                            ),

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

      String hint

      ){


    return TextField(


      controller:controller,


      decoration:InputDecoration(


        hintText:hint,


        hintStyle:const TextStyle(

          color:Colors.white70,

        ),


        filled:true,


        fillColor:Colors.white.withOpacity(0.25),



        border:OutlineInputBorder(

          borderRadius:BorderRadius.circular(20),

          borderSide:BorderSide.none,

        ),


      ),


    );


  }


}