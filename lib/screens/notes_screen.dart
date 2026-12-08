import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';


class NotesScreen extends StatefulWidget {

  const NotesScreen({super.key});


  @override
  State<NotesScreen> createState() => _NotesScreenState();

}



class _NotesScreenState extends State<NotesScreen> {


  final noteController = TextEditingController();



  @override
  Widget build(BuildContext context) {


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


              child:Column(


                children:[



                  const SizedBox(height:25),





                  const Text(

                    "My Notes",

                    style:TextStyle(

                      color:Colors.white,

                      fontSize:32,

                      fontWeight:FontWeight.bold,

                    ),

                  ),




                  Lottie.asset(

                    'assets/animations/note.json',

                    height:170,

                    repeat:false,

                  ),




                  const SizedBox(height:10),





                  Container(


                    margin:const EdgeInsets.all(20),


                    padding:const EdgeInsets.all(20),




                    decoration:BoxDecoration(


                      color:const Color(0xfffff8e7),


                      borderRadius:

                      BorderRadius.circular(25),



                      boxShadow:[


                        BoxShadow(

                          color:Colors.black.withOpacity(0.15),

                          blurRadius:10,

                          offset:const Offset(0,5),

                        )

                      ],


                    ),




                    child:Column(


                      children:[



                        Row(


                          children:[


                            const Icon(

                              Icons.push_pin,

                              color:Colors.pink,

                            ),



                            const SizedBox(width:10),



                            const Text(

                              "Cute Notebook",

                              style:TextStyle(

                                color:Colors.brown,

                                fontSize:22,

                                fontWeight:FontWeight.bold,

                              ),

                            ),



                          ],

                        ),




                        const SizedBox(height:15),




                        TextField(


                          controller:noteController,


                          maxLines:8,



                          decoration:InputDecoration(


                            hintText:

                            "Write your notes here ✨\n\n• Assignment ideas\n• Exam notes\n• Important reminders",



                            hintStyle:const TextStyle(

                              color:Colors.grey,

                            ),




                            filled:true,



                            fillColor:Colors.white,



                            border:OutlineInputBorder(


                              borderRadius:

                              BorderRadius.circular(20),


                              borderSide:

                              BorderSide.none,


                            ),


                          ),


                        ),




                        const SizedBox(height:15),





                        ElevatedButton.icon(


                          onPressed:(){


                            if(noteController.text.isNotEmpty){


                              ScaffoldMessenger.of(context)

                                  .showSnackBar(

                                const SnackBar(

                                  content:

                                  Text("Note Saved ✨"),

                                ),

                              );


                            }


                          },



                          icon:const Icon(

                            Icons.save,

                          ),



                          label:const Text(

                            "Save Note",

                          ),



                          style:ElevatedButton.styleFrom(


                            backgroundColor:

                            Colors.pinkAccent,


                            foregroundColor:

                            Colors.white,



                            shape:

                            RoundedRectangleBorder(

                              borderRadius:

                              BorderRadius.circular(20),

                            ),


                          ),


                        ),



                      ],

                    ),


                  ),


                ],

              ),

            ),


          ),


        ),


      ),


    );


  }


}