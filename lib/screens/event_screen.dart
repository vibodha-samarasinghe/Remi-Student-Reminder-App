import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/event_model.dart';
import '../models/reminder_model.dart';
import '../services/notification_service.dart';


class EventScreen extends StatefulWidget {

  const EventScreen({super.key});

  @override
  State<EventScreen> createState() => _EventScreenState();

}



class _EventScreenState extends State<EventScreen> {


  final titleController = TextEditingController();

  final locationController = TextEditingController();


  DateTime? selectedDate;

  int reminderMinutes = 15;


  List<EventModel> events = [];




  @override
  void initState(){

    super.initState();

    loadEvents();

  }




  @override
  void dispose(){

    titleController.dispose();

    locationController.dispose();

    super.dispose();

  }





  Future<void> loadEvents() async {

    final prefs = await SharedPreferences.getInstance();

    String? data = prefs.getString("events");


    if(data != null){

      List list = jsonDecode(data);


      setState((){

        events = list

            .map(

              (item)=> EventModel.fromJson(item),

        )

            .toList();

      });

    }

  }






  Future<void> saveEvents() async {


    final prefs = await SharedPreferences.getInstance();


    await prefs.setString(

      "events",

      jsonEncode(

        events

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

        selectedDate = date;

      });

    }


  }







  void addEvent(){


    if(

    titleController.text.isEmpty ||

        locationController.text.isEmpty ||

        selectedDate == null

    ){

      return;

    }




    EventModel event = EventModel(

      title:titleController.text,

      location:locationController.text,

      eventDate:selectedDate!,

      reminderMinutes:reminderMinutes,

    );




    setState((){

      events.add(event);

    });



    saveEvents();



    NotificationService.scheduleReminder(

      ReminderModel(

        title:event.title,

        type:"Event",

        dateTime:event.eventDate,

        reminderMinutes:event.reminderMinutes,

      ),

    );



    titleController.clear();

    locationController.clear();


  }







  void deleteEvent(int index){


    setState((){

      events.removeAt(index);

    });


    saveEvents();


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

                    "assets/animations/event.json",

                    height:180,

                    repeat:false,

                  ),





                  const Text(

                    "Campus Events",

                    style:TextStyle(

                      color:Colors.white,

                      fontSize:30,

                      fontWeight:FontWeight.bold,

                    ),

                  ),





                  const SizedBox(height:25),





                  inputBox(

                    titleController,

                    "Event Name",

                  ),




                  const SizedBox(height:15),




                  inputBox(

                    locationController,

                    "Location",

                  ),




                  const SizedBox(height:15),




                  ElevatedButton(

                    onPressed:pickDate,

                    child:Text(

                      selectedDate==null

                          ?

                      "Select Event Date"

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

                    onPressed:addEvent,

                    child:const Text(

                      "Save Event",

                    ),

                  ),





                  const SizedBox(height:25),





                  ...events.asMap().entries.map((entry){


                    int index=entry.key;


                    EventModel item=entry.value;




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

                                  item.location,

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

                              deleteEvent(index);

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