import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {

  DateTime selectedDay = DateTime.now();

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

                const Text(

                  "Calendar",

                  style: TextStyle(

                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,

                  ),

                ),


                const SizedBox(height: 20),


                Container(

                  decoration: BoxDecoration(

                    color: Colors.white.withOpacity(0.2),

                    borderRadius: BorderRadius.circular(25),

                  ),


                  child: TableCalendar(

                    focusedDay: selectedDay,

                    firstDay: DateTime(2020),

                    lastDay: DateTime(2035),


                    selectedDayPredicate: (day){

                      return isSameDay(selectedDay, day);

                    },


                    onDaySelected: (selected, focused){

                      setState(() {

                        selectedDay = selected;

                      });

                    },


                    calendarStyle: const CalendarStyle(

                      defaultTextStyle: TextStyle(
                        color: Colors.white,
                      ),

                      weekendTextStyle: TextStyle(
                        color: Colors.white,
                      ),

                      todayDecoration: BoxDecoration(

                        color: Colors.blue,

                        shape: BoxShape.circle,

                      ),

                      selectedDecoration: BoxDecoration(

                        color: Colors.orange,

                        shape: BoxShape.circle,

                      ),

                    ),


                    headerStyle: const HeaderStyle(

                      formatButtonVisible: false,

                      titleTextStyle: TextStyle(

                        color: Colors.white,

                        fontSize: 18,

                      ),

                      leftChevronIcon: Icon(

                        Icons.chevron_left,

                        color: Colors.white,

                      ),

                      rightChevronIcon: Icon(

                        Icons.chevron_right,

                        color: Colors.white,

                      ),

                    ),

                  ),

                ),

              ],

            ),

          ),

        ),

      ),

    );

  }

}