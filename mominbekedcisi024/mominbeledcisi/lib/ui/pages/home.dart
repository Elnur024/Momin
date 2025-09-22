import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:mominbeledcisi/services/permission.dart';
import 'package:adhan/adhan.dart';
import 'package:intl/intl.dart';
import 'package:mominbeledcisi/ui/pages/choose_city.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:video_player/video_player.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextStyle _txtStyle =
      const TextStyle(color: Color(0xFFFFFFFF), fontWeight: FontWeight.bold);
  List<String> storyNames = ["ksksksksk"];
  List<String> data = [
    'QURAN',
    'ƏHKAM',
    'ƏQAİD',
    'DUA-ZİKR',
    'TƏQVİM',
    'MEDİA',
    'XİDMƏT',
    'KİTAB',
    'DİGƏR'
  ];
  final List<String> imgs = [
    'assets/quran.png',
    'assets/ehkam.png',
    'assets/eqaid.png',
    'assets/dua.png',
    'assets/teqvim.png',
    'assets/media.png',
    'assets/xidmet.png',
    'assets/kitab.png',
    'assets/diger.png',
  ];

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
    "Rəbiü'l-əvvəl","Rəbiü'l-axır",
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

  String selectedCity = "";

  double latitude = 0.0;

  double longtitude = 0.0;

  int cityDiffMins = 0;

  List<dynamic> stories = [];

  late ImageProvider image;

  late VideoPlayerController _controller;

  Future<void> fetchStories() async {
    try {
      final response = await http
          .get(Uri.parse("https://mominbeledcisi.az/stories.json"));
      if (response.statusCode == 200) {
        setState(() {
          stories = json.decode(response.body);
        });
      } else {
        throw Exception('if else error');
      }
    } catch (e) {
      throw Exception('try catch error');
    }
  }

  @override
  void initState() {
    image = getImageForTime();
    AlarmPermissions.checkNotificationPermission();
    _getSavedCity();
    fetchStories();
    super.initState();
    _initializeVideo();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _initializeVideo() {
    int hour = DateTime.now().hour;

    if (hour >= 6 && hour < 9) {
      _setVideoPath('assets/morning.mp4');
    } else if (hour >= 9 && hour < 18) {
      _setVideoPath('assets/afternoon.mp4');
    }else if (hour >= 18 && hour < 23) {
    _setVideoPath('assets/night.mp4');
    } else {
      _setVideoPath('assets/evening.mp4');
    }

  }


  @override
  Widget build(BuildContext context) {
    final myCoordinates =
    Coordinates(40.4093, 49.8671); // Replace with your own location lat, lng.
    final CalculationParameters params = CalculationParameters(fajrAngle: 16, ishaAngle: 15, madhab: Madhab.hanafi);
    final prayerTimes = PrayerTimes.today(myCoordinates, params);
    final today = DateTime.now();
    final tomorrow = today.add(Duration(days: 1));
    final tomorrowComponents = DateComponents(tomorrow.year, tomorrow.month, tomorrow.day,);
    final prayerTimesTomorrow = PrayerTimes.utc(myCoordinates, tomorrowComponents, params);
    String fajr = DateFormat.Hm().format(prayerTimes.fajr.add(Duration(minutes: cityDiffMins)));
    String sunrise = DateFormat.Hm().format(prayerTimes.sunrise.add(Duration(minutes: cityDiffMins)));
    String dhuhr = DateFormat.Hm().format(prayerTimes.dhuhr.add(Duration(minutes: cityDiffMins)));
    String asr = DateFormat.Hm().format(prayerTimes.asr.add(Duration(minutes: cityDiffMins)));
    String magrib = DateFormat.Hm().format(prayerTimes.maghrib.add(Duration(minutes: 16 + cityDiffMins)));
    String isha = DateFormat.Hm().format(prayerTimes.isha.add(Duration(minutes: cityDiffMins)));

    HijriCalendar.setLocal('en');
    String formattedDate =
        "${now.day} ${monthNames[now.month - 1]} ${now.year}";
    String formattedHijriDate =
        "${hijriDate.hDay} ${hijriMonthNames[hijriDate.hMonth - 1]} ${hijriDate.hYear}";
    /*
    final alarmSetting1 = AlarmSettings(
      id: 16,
      dateTime: prayerTimesTomorrow.fajr,
      assetAudioPath: 'assets/azan.mp3',
      loopAudio: false,
      vibrate: false,
      volume: 0.8,
      fadeDuration: 3.0,
      warningNotificationOnKill: Platform.isIOS,
      androidFullScreenIntent: true,
      notificationSettings: const NotificationSettings(
        title: 'Sübh azanı',
        body: 'Sübh namazının vaxtıdır.',
        stopButton: 'Dayandır',
        icon: 'notification_icon',
      ),
    );
    final alarmSetting2 = AlarmSettings(
      id: 42,
      dateTime: prayerTimes.asr,
      assetAudioPath: 'assets/azan.mp3',
      loopAudio: false,
      vibrate: false,
      volume: 0.8,
      fadeDuration: 3.0,
      warningNotificationOnKill: Platform.isIOS,
      androidFullScreenIntent: true,
      notificationSettings: const NotificationSettings(
        title: 'Zöhr azanı',
        body: 'Zöhr namazının vaxtıdır.',
        stopButton: 'Dayandır',
        icon: 'notification_icon',
      ),
    );
    final alarmSetting3 = AlarmSettings(
      id: 44,
      dateTime: prayerTimes.maghrib,
      assetAudioPath: 'assets/azan.mp3',
      loopAudio: false,
      vibrate: false,
      volume: 0.8,
      fadeDuration: 3.0,
      warningNotificationOnKill: Platform.isIOS,
      androidFullScreenIntent: true,
      notificationSettings: const NotificationSettings(
        title: 'Məğrib azanı',
        body: 'Məğrib namazının vaxtıdır.',
        stopButton: 'Dayandır',
        icon: 'notification_icon',
      ),
    );
    _setAlarm(alarmSetting1, alarmSetting2, alarmSetting3);
*/
    return Column(
      children: [
        Expanded(
          flex: 5,
          child: Stack(
            children: [
              SizedBox.expand(
                child: FittedBox(
                  fit: BoxFit.cover, // Adjust video to cover the screen
                  child: SizedBox(
                    width: _controller.value.size.width,
                    height: _controller.value.size.height,
                    child: Image.asset('/assets/sunset.png'),
                  ),
                ),
              ),
              SizedBox.expand(
                child: FittedBox(
                  fit: BoxFit.cover, // Adjust video to cover the screen
                  child: SizedBox(
                    width: _controller.value.size.width,
                    height: _controller.value.size.height,
                    child: VideoPlayer(_controller),
                  ),
                ),
              ),
              /*Image(
                  image: image,
                  fit: BoxFit.cover,
                  width: double.maxFinite,
              height: double.maxFinite,),*/
              Align(
                alignment: Alignment.center,
                child: Column(
                  children: [
                    Text(formattedDate,
                      style: _txtStyle,
                    ),
                    Text(formattedHijriDate, style: _txtStyle),
                  ],
                ),
              ),
              const Align(
                alignment: Alignment.topLeft,
                child: Icon(
                  Icons.notifications,
                  color: Colors.white,
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).push<void>(
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) => const ChooseCityPage(),
                      ),
                    ).then((_) {
                      // Load city when returning to this page
                      _getSavedCity();
                    });
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Icon(
                        Icons.location_pin,
                        color: Colors.white,
                      ),
                      Text(selectedCity, style: TextStyle(color: Colors.white),)
                    ],
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text('Sübh\n$fajr', style: _txtStyle),
                      Text('Gün\n$sunrise', style: _txtStyle),
                      Text('Zöhr\n$dhuhr', style: _txtStyle),
                      Text('Əsr\n$asr', style: _txtStyle),
                      Text('Məğrib\n$magrib', style: _txtStyle),
                      Text('İşa\n$isha', style: _txtStyle),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
        Expanded(
            flex: 2,
            child: stories.isEmpty
                  ? Center(child: CircularProgressIndicator())
                  : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: stories.take(3).map((story) {
                      return InkWell(
                        onTap: () {
                          Navigator.pushNamed(context, '/storyPage', arguments: "{\"url\": \"${story['title']}\", \"link\": \"${story['link']}\"}");
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 40,
                                backgroundImage: NetworkImage(story['image']),
                              ),
                              SizedBox(height: 8),
                              Text(story['title'], style: TextStyle(fontSize: 14)),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
              ),
        ),
        Expanded(
          flex: 6,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0, 0.0),
            child: GridView.builder(
                scrollDirection: Axis.vertical,
                shrinkWrap: true,
                itemCount: data.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                childAspectRatio: 8/7),
                itemBuilder: (BuildContext context, int index) {
                  return InkWell(
                    onTap: () {
                      if(index == 4) {
                        Navigator.pushNamed(context, '/calendarPage');
                      } else {
                        Navigator.pushNamed(context, '/contentPage', arguments: data[index]);
                      }

                      // push(context, CategoriesPage(true, index));
                    },
                    child: Container(
                        child: Column(children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: AspectRatio(
                            aspectRatio: 1 / 1,
                            child: Center(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10.0),
                                // Set the border radius here
                                child: Image.asset(
                                  imgs[index],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      FittedBox(
                          child: Text(
                        data[index],
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ))
                    ])),
                  );
                }),
          ),
        ),
      ],
    );
  }
/*
  void _setAlarm(AlarmSettings alarmSetting1, AlarmSettings alarmSetting2, AlarmSettings alarmSetting3) async {
    if (await Alarm.isRinging(16) && DateTime.now().isAfter(alarmSetting1.dateTime.add(Duration(minutes: 7)))) {
      Alarm.stop(16);
    }
    if (await Alarm.isRinging(16) && DateTime.now().isAfter(alarmSetting2.dateTime.add(Duration(minutes: 7)))) {
      Alarm.stop(42);
    }
    if (await Alarm.isRinging(16) && DateTime.now().isAfter(alarmSetting3.dateTime.add(Duration(minutes: 7)))) {
      Alarm.stop(44);
    }
    if(DateTime.now().isBefore(alarmSetting1.dateTime)) {
      await Alarm.set(alarmSettings: alarmSetting1);
    }
    if(DateTime.now().isBefore(alarmSetting2.dateTime)) {
      await Alarm.set(alarmSettings: alarmSetting2);
    }
    if(DateTime.now().isBefore(alarmSetting3.dateTime)) {
      await Alarm.set(alarmSettings: alarmSetting3);
    }
  }
*/

  Future<void> _getSavedCity() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String cityName = prefs.getString('cityName') ?? 'Bakı';
    double savedLatitude = prefs.getDouble('latitude') ?? 40.4093;
    double savedLongitude = prefs.getDouble('longitude') ?? 49.8671;
    int savedCityDiffMins = prefs.getInt('cityDiffMins') ?? 0;

    setState(() {
      selectedCity = cityName;
      latitude = savedLatitude;
      longtitude = savedLongitude;
      cityDiffMins = savedCityDiffMins;
    });

    print("Saved City: $cityName, Latitude: $latitude, Longitude: $longtitude");
  }

  ImageProvider getImageForTime() {
    int hour = DateTime.now().hour;

    if (hour >= 6 && hour < 9) {
      return AssetImage('assets/file.png'); // Morning (6 AM - 11:59 AM)
    } else if (hour >= 9 && hour < 18) {
      return AssetImage('assets/sunset.png'); // Afternoon (12 PM - 5:59 PM)
    }else if (hour >= 18 && hour < 23) {
      return AssetImage('assets/sunset.png'); // Afternoon (12 PM - 5:59 PM)
    } else {
      return AssetImage('assets/night.png'); // Night (6 PM - 5:59 AM)
    }
  }

  void _setVideoPath(String videoPath) {
      _controller = VideoPlayerController.asset(videoPath)
        ..initialize().then((_) {
          setState(() {
            // Update the UI once the video is ready
          });
          _controller.play(); // Auto-play the video
        })
        ..setLooping(true); // Loop the video
  }

}
