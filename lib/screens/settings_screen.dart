import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/google_auth_service.dart';


class SettingsScreen extends StatefulWidget {

  final Function(bool) changeTheme;
  final bool isDark;


  const SettingsScreen({

    super.key,

    required this.changeTheme,

    required this.isDark,

  });


  @override
  State<SettingsScreen> createState() => _SettingsScreenState();

}





class _SettingsScreenState extends State<SettingsScreen> {


  late bool darkMode;


  bool notifications = true;


  bool isLoggedIn = false;


  String userName = "Guest User";

  String email = "Not connected";

  String photoUrl = "";



  final GoogleAuthService googleAuthService =
      GoogleAuthService();





  @override
  void initState() {

    super.initState();

    darkMode = widget.isDark;

    checkLogin();

  }





  Future<void> checkLogin() async {


    User? user = FirebaseAuth.instance.currentUser;


    if(user != null){


      setState((){


        isLoggedIn = true;


        userName = user.displayName ?? "Guest User";


        email = user.email ?? "";


        photoUrl = user.photoURL ?? "";


      });


    }


  }






  Future<void> googleLogin() async {


    User? user =
        await googleAuthService.signInWithGoogle();



    if(user != null){


      setState((){


        isLoggedIn = true;


        userName = user.displayName ?? "Guest User";


        email = user.email ?? "";


        photoUrl = user.photoURL ?? "";


      });


    }


  }





  Future<void> logout() async {


    await googleAuthService.signOut();



    setState((){


      isLoggedIn = false;


      userName = "Guest User";


      email = "Not connected";


      photoUrl = "";


    });


  }







  @override
  Widget build(BuildContext context) {


    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,

      body: Container(


        width: double.infinity,


        decoration: BoxDecoration(


          gradient: darkMode

          ? const LinearGradient(

              colors:[

                Color(0xff111827),

                Color(0xff1e293b),

                Color(0xff020617),

              ],

            )


          : const LinearGradient(

              colors:[

                Color(0xffffe082),

                Color(0xff7dd3fc),

                Color(0xff1e3a8a),

              ],

            ),


        ),




        child: SafeArea(
        top: false,
        bottom: false,

        child: SingleChildScrollView(

        physics: const BouncingScrollPhysics(),

        padding: const EdgeInsets.fromLTRB(
          20,
          40,
          20,
          120,
   ),

  child: Column(


              crossAxisAlignment:

              CrossAxisAlignment.start,



              children:[



                const Text(

                  "Settings",

                  style:TextStyle(

                    color:Colors.white,

                    fontSize:32,

                    fontWeight:FontWeight.bold,

                  ),

                ),




                const SizedBox(height:30),




                profileSection(),



                const SizedBox(height:20),




                settingCard(

                  icon:Icons.notifications,

                  title:"Notifications",

                  subtitle:"Reminder alerts",


                  child:Switch(

                    value:notifications,


                    activeColor:Colors.blue,


                    onChanged:(value){

                      setState((){

                        notifications=value;

                      });

                    },

                  ),

                ),





                settingCard(

                  icon:Icons.dark_mode,

                  title:"Dark Mode",

                  subtitle:"Change app theme",


                  child:Switch(

                    value:darkMode,


                    activeColor:Colors.blue,


                    onChanged:(value){


                      setState((){


                        darkMode=value;


                      });



                      widget.changeTheme(value);


                    },


                  ),

                ),




                aboutSection(),
              ],


            ),


          ),


        ),


      ),


    );


  }








  Widget profileSection(){


    return Container(


      padding:const EdgeInsets.all(20),


      decoration:BoxDecoration(


        color:Colors.white.withOpacity(0.20),


        borderRadius:BorderRadius.circular(25),


        border:Border.all(

          color:Colors.white.withOpacity(0.35),

        ),

      ),



      child:Column(


        children:[



          CircleAvatar(


            radius:45,


            backgroundColor:

            Colors.white.withOpacity(0.3),



            backgroundImage:

            photoUrl.isNotEmpty

            ?

            NetworkImage(photoUrl)

            :

            null,



            child:

            photoUrl.isEmpty

            ?

            const Icon(

              Icons.person,

              size:50,

              color:Colors.white,

            )

            :

            null,


          ),




          const SizedBox(height:15),




          Text(

            userName,

            style:const TextStyle(

              color:Colors.white,

              fontSize:22,

              fontWeight:FontWeight.bold,

            ),

          ),



          const SizedBox(height:5),




          Text(

            email,

            style:const TextStyle(

              color:Colors.white70,

            ),

          ),



          const SizedBox(height:20),




          SizedBox(

            width:double.infinity,


            child:ElevatedButton.icon(


              onPressed:

              isLoggedIn

              ?

              logout

              :

              googleLogin,



              icon:Icon(

                isLoggedIn

                ?

                Icons.logout

                :

                Icons.login,

              ),




              label:Text(

                isLoggedIn

                ?

                "Logout"

                :

                "Continue with Google",

              ),



              style:ElevatedButton.styleFrom(

                padding:const EdgeInsets.symmetric(

                  vertical:14,

                ),

                backgroundColor:Colors.white,

                foregroundColor:Colors.black,

                shape:RoundedRectangleBorder(

                  borderRadius:BorderRadius.circular(18),

                ),

              ),



            ),


          ),


        ],


      ),


    );


  }
    Widget aboutSection(){

    return Container(

      margin:const EdgeInsets.only(top:15),

      padding:const EdgeInsets.all(20),


      decoration:BoxDecoration(

        color:Colors.white.withOpacity(0.20),

        borderRadius:BorderRadius.circular(25),

        border:Border.all(

          color:Colors.white.withOpacity(0.35),

        ),

      ),


      child:const Column(

        crossAxisAlignment:

        CrossAxisAlignment.start,


        children:[


          Text(

            "🤖 About Remi",

            style:TextStyle(

              color:Colors.white,

              fontSize:22,

              fontWeight:FontWeight.bold,

            ),

          ),



          SizedBox(height:12),



          Text(

            "Remi is a Smart Student Planner designed for university students. Manage assignments, exams, presentations, campus events and notes with reminders in one place.",

            style:TextStyle(

              color:Colors.white70,

              fontSize:15,

              height:1.5,

            ),

          ),



          SizedBox(height:15),



          Divider(

            color:Colors.white30,

          ),



          SizedBox(height:10),



          Text(

            "Version 1.0.0",

            style:TextStyle(

              color:Colors.white,

              fontWeight:FontWeight.bold,

            ),

          ),



          Text(

            "Developed with Flutter & Firebase",

            style:TextStyle(

              color:Colors.white70,

            ),

          ),


        ],

      ),

    );


  }







  Widget settingCard({

    required IconData icon,

    required String title,

    required String subtitle,

    required Widget child,

  }){


    return Container(


      margin:const EdgeInsets.only(bottom:15),


      padding:const EdgeInsets.all(18),



      decoration:BoxDecoration(


        color:Colors.white.withOpacity(0.20),


        borderRadius:BorderRadius.circular(25),



        border:Border.all(

          color:Colors.white.withOpacity(0.35),

        ),


      ),




      child:Row(


        children:[



          Icon(

            icon,

            color:Colors.white,

            size:35,

          ),




          const SizedBox(width:20),





          Expanded(


            child:Column(


              crossAxisAlignment:

              CrossAxisAlignment.start,



              children:[



                Text(

                  title,

                  style:const TextStyle(

                    color:Colors.white,

                    fontSize:20,

                    fontWeight:FontWeight.bold,

                  ),

                ),




                Text(

                  subtitle,

                  style:const TextStyle(

                    color:Colors.white70,

                  ),

                ),



              ],


            ),


          ),




          child,



        ],


      ),


    );


  }


}