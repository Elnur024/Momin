import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  List<String> monthNames = [
    "Yanvar",
    "Fevral",
    "Mart",
    "Aprel",
    "May",
    "İyun",
    "İyul",
    "Avqust",
    "Sentyabr",
    "Oktyabr",
    "Noyabr",
    "Dekabr",
  ];
  List<String> hijriMonthNames = [
    "Muharram",
    "Səfər",
    "Rəbiü'l-əvvəl",
    "Rəbiü'l-axır",
    "Cəmadiyü'l-əvvəl",
    "Cəmadiyü'l-axır",
    "Rəcəb",
    "Şaban",
    "Ramazan",
    "Şəvval",
    "Zü'l-qədə",
    "Zü'l-hiccə",
  ];
  HijriCalendar hijriDate = HijriCalendar.now();
  DateTime now = DateTime.now();

  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    HijriCalendar.setLocal('en');
    HijriCalendar selectedHijriDate = HijriCalendar.fromDate(selectedDate);
    String formattedDate = "${selectedDate.day} ${monthNames[selectedDate.month - 1]}";
    String formattedHijriDate = "${selectedHijriDate.hDay} ${hijriMonthNames[selectedHijriDate.hMonth - 1]}";
    return Scaffold(
      appBar: AppBar(
        title: Text("Təqvim"),
      ),
      body: Container(
        color: Colors.black12,
        child: Column(
          children: [
            Localizations.override(
              context: context,
              locale: const Locale('az'),
              // Using a Builder to get the correct BuildContext.
              // Alternatively, you can create a new widget and Localizations.override
              // will pass the updated BuildContext to the new widget.
              child: Builder(
                builder: (context) {
                  // A toy example for an internationalized Material widget.
                  return Container(
                    margin: EdgeInsets.all(8.0),
                    padding: EdgeInsets.all(4.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20)
                    ),
                    child: CalendarDatePicker(
                      initialDate: DateTime.now(),
                      firstDate: DateTime(1900),
                      lastDate: DateTime(2100),
                      onDateChanged: (value) {
                        setState(() {
                          selectedDate = value;
                        });

                      },
                    ),
                  );
                },
              ),
            ),
            Container(
              margin: EdgeInsets.all(8.0),
              padding: EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white
              ),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(6.0),
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20))
                    ),
                    child: IntrinsicHeight(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Column(
                            children: [
                              Text("${selectedHijriDate.hDay}", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),),
                              Text("${selectedHijriDate.hYear} ${hijriMonthNames[selectedHijriDate.hMonth - 1]}", style: TextStyle(
                                  color: Colors.black87),),
                            ],
                          ),
                          VerticalDivider(thickness: 2, color: Colors.black54,),
                          Column(
                            children: [
                              Text("${selectedDate.day}", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),),
                              Text("${selectedDate.year} ${monthNames[selectedDate.month - 1]}", style: TextStyle(
                                  color: Colors.black87),),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 6,),
                  FutureBuilder<Map<String, dynamic>>(
                    future: loadJsonData(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      } else {
                        String hijriEvent = snapshot.data!["${selectedHijriDate.hDay}.${selectedHijriDate.hMonth}"]??"Bu gün üçün hicri təqvimdə xüsusi hadisə yoxdur.";
                        String azEvent = snapshot.data!["${selectedDate.day}.${selectedDate.month}.az"]??"Bu gün üçün miladi təqvimdə xüsusi hadisə yoxdur.";
                        return Column(
                            children: [
                              Text("$hijriEvent"),
                              Text("$azEvent"),
                            ]
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
            /*
          //TODO uncomment for activating Ramazan 2025
            Container(
                margin: EdgeInsets.all(4.0),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/listbg1.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.all(4.0),
                  title: Align(
                    alignment: Alignment.center,
                    child: Text("Ramazan 2025",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),),
                  ),
                  onTap: () {
                    Navigator.pushNamed(context, '/contentPage', arguments: "%C6%8FHKAM/3%20AYLAR/RAMAZAN%20AYI/Ramazan Təqvimi 2025");
                  },
                ))*/
          ],
        ),
      ),
    );
  }

  Future<Map<String, dynamic>> loadJsonData() async {
    final String response = await rootBundle.loadString('assets/calendar.json');
    return json.decode(response);
  }
}
