import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'services/notification_service.dart';


import 'screens/home_screen.dart';
import 'screens/calendar_screen.dart';
import 'screens/add_screen.dart';
import 'screens/notes_screen.dart';
import 'screens/settings_screen.dart';
import 'package:timezone/data/latest.dart' as tz;



void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,

  );
  tz.initializeTimeZones();
  await NotificationService.initialize();

  // Initialize Remi notifications
  await NotificationService.initialize();



  final prefs = await SharedPreferences.getInstance();


  final isDark = prefs.getBool("darkMode") ?? false;



  runApp(

    RemiApp(

      isDark: isDark,

    ),

  );


}





class RemiApp extends StatefulWidget {

  final bool isDark;


  const RemiApp({

    super.key,

    required this.isDark,

  });



  static _RemiAppState? of(BuildContext context){

    return context.findAncestorStateOfType<_RemiAppState>();

  }



  @override
  State<RemiApp> createState() => _RemiAppState();

}






class _RemiAppState extends State<RemiApp> {


  late bool isDarkMode;



  @override
  void initState(){

    super.initState();

    isDarkMode = widget.isDark;

  }





  Future<void> changeTheme(bool value) async {


    setState(() {

      isDarkMode = value;

    });



    final prefs = await SharedPreferences.getInstance();


    await prefs.setBool(

      "darkMode",

      value,

    );


  }






  @override
  Widget build(BuildContext context) {


    return MaterialApp(


      debugShowCheckedModeBanner:false,


      title:"Remi",



      theme: ThemeData(

        brightness: Brightness.light,

        fontFamily:"Verdana",

        colorScheme: ColorScheme.fromSeed(

          seedColor:Colors.blue,

        ),

        useMaterial3:true,

      ),




      darkTheme: ThemeData(

        brightness:Brightness.dark,

        fontFamily:"Verdana",

        colorScheme:ColorScheme.fromSeed(

          seedColor:Colors.blue,

          brightness:Brightness.dark,

        ),

        useMaterial3:true,

      ),




      themeMode:

        isDarkMode

        ? ThemeMode.dark

        : ThemeMode.light,



      home: MainScreen(

        changeTheme: changeTheme,

        isDark: isDarkMode,

      ),


    );


  }


}
class MainScreen extends StatefulWidget {


  final Function(bool) changeTheme;

  final bool isDark;



  const MainScreen({

    super.key,

    required this.changeTheme,

    required this.isDark,

  });



  @override
  State<MainScreen> createState() => _MainScreenState();


}






class _MainScreenState extends State<MainScreen> {


  int currentIndex = 0;



  @override
  Widget build(BuildContext context) {


    final screens = [

      const HomeScreen(),

      const CalendarScreen(),

      const AddScreen(),

      const NotesScreen(),

      SettingsScreen(
        changeTheme: widget.changeTheme,
        isDark: widget.isDark,
      ),

    ];




    return Scaffold(


      

      extendBody:true,

      body:screens[currentIndex],





      bottomNavigationBar: Container(


        margin:const EdgeInsets.all(15),



        decoration:BoxDecoration(


          color: Theme.of(context)

              .colorScheme

              .surface

              .withOpacity(0.35),



          borderRadius:

            BorderRadius.circular(30),



          border:Border.all(

            color:Colors.white.withOpacity(0.3),

          ),


        ),





        child:ClipRRect(


          borderRadius:

            BorderRadius.circular(30),



          child:BottomNavigationBar(


            currentIndex:currentIndex,



            onTap:(index){


              setState((){


                currentIndex=index;


              });


            },




            backgroundColor:

              Colors.transparent,



            elevation:0,



            selectedItemColor:

              Theme.of(context)

              .colorScheme

              .primary,



            unselectedItemColor:

              Colors.grey,



            type:

              BottomNavigationBarType.fixed,




            items:const [



              BottomNavigationBarItem(

                icon:Icon(Icons.home),

                label:"Home",

              ),



              BottomNavigationBarItem(

                icon:Icon(Icons.calendar_month),

                label:"Calendar",

              ),



              BottomNavigationBarItem(

                icon:Icon(Icons.add_circle),

                label:"Add",

              ),



              BottomNavigationBarItem(

                icon:Icon(Icons.note),

                label:"Notes",

              ),



              BottomNavigationBarItem(

                icon:Icon(Icons.settings),

                label:"Settings",

              ),



            ],


          ),


        ),


      ),


    );


  }


}