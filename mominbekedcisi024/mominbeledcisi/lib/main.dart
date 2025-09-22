import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:mominbeledcisi/firebase_options.dart';
import 'package:mominbeledcisi/ui/pages/calendar.dart';
import 'package:mominbeledcisi/ui/pages/chat.dart';
import 'package:mominbeledcisi/ui/pages/content.dart';
import 'package:mominbeledcisi/ui/pages/donate.dart';
import 'package:mominbeledcisi/ui/pages/home.dart';
import 'package:mominbeledcisi/ui/pages/profile.dart';
import 'package:mominbeledcisi/ui/pages/service.dart';
import 'package:alarm/alarm.dart' as alarm;
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:mominbeledcisi/ui/pages/story.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  await alarm.Alarm.init();
  runApp(const MyApp());
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print("Background message received: ${message.messageId}");
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mömin Bələdçisi',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [
        Locale('az'),
      ],
      locale: Locale('az'),
      home: MyHomePage(title: "Mömin Bələdçisi +",),
      routes: {
        '/storyPage': (context) => StoryPage(),
        '/contentPage': (context) => ContentPage(),
        '/calendarPage': (context) => CalendarPage(),
        '/servicePage': (context) => ServicePage()
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final int _counter = 0;
  int _bottomIndex = 0;
  final List<Widget> _pages = [
    const HomePage(),
    const ChatPage(),
    const DonatePage(),
    const ProfilePage()
  ];
  @override
  void initState() {
    super.initState();
    requestPermission();  // Request FCM notification permission
    getToken();  // Get FCM token
    setupFCMListeners();
    // Show the Beta Version popup when the app starts
/*    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showBetaPopup(context);
    });*/
  }

  void requestPermission() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print("User granted permission");
    } else {
      print("User declined permission");
    }
  }

  /// Get FCM token for this device
  void getToken() async {
    String? token = await FirebaseMessaging.instance.getToken();
    print("FCM Token: $token");
  }

  /// Setup foreground and background FCM listeners
  void setupFCMListeners() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("Foreground message received: ${message.notification?.title}");
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print("Notification clicked: ${message.data}");
    });
  }

 /* void _showBetaPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Beta Versiya"),
          content: Text("Qeyd: Mobil tətbiq üzərində işlər davam edir. Siz hazırda mobil tətbiqin beta versiyasından istifadə edirsiniz."),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }*/

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.

    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        useLegacyColorScheme: false,
        backgroundColor: const Color(0xFF500303),
        selectedItemColor: const Color(0xFFFFFFFF),
        unselectedItemColor: const Color(0xFFCCCCCC),
        currentIndex: _bottomIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _bottomIndex = index;
          });
          },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Əsas",),
          BottomNavigationBarItem(icon: Icon(Icons.mail), label: "Müzakirə",),
          BottomNavigationBarItem(icon: Icon(Icons.handshake), label: "Dəstək",),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Mən",),
        ]),
      body: SafeArea(
          child: IndexedStack(
            index: _bottomIndex,
            children: _pages,
          )), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
