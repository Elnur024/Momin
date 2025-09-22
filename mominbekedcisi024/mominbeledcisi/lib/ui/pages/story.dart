import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'dart:convert';

class StoryPage extends StatefulWidget {
  const StoryPage({super.key});

  @override
  State<StoryPage> createState() => _StoryPageState();
}

class _StoryPageState extends State<StoryPage> {
  List<String> folderNames = [];
  bool isLoading = true;
  bool isJSON = true;
  String? jsonUrl;
  late final WebViewController controller;
  bool _hasError = false;
  String argsString = '';
  var link;

  @override
  void initState() {
    super.initState();

    // Fetch the folders once the screen is loaded
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Safely retrieving arguments
      final argsString = ModalRoute.of(context)?.settings.arguments.toString();
      print(argsString);
      if (argsString != null) {
        try {
          // Decode the string into a Map<String, String>

          // Update state with decoded arguments
          setState(() {
            Map<String, String> args = jsonDecode(argsString).cast<String, String>();
            link = args['link'];
            jsonUrl = args['url'];
            fetchFolders(jsonUrl!);
          });
         /* Map<String, String> args = jsonDecode(argsString).cast<String, String>();
          jsonUrl = args['url'];

          if (jsonUrl != null) {
            fetchFolders(jsonUrl!);
            print('Link: $link, URL: $jsonUrl');
          }*/
        } catch (e) {
          print('Error decoding arguments: $e');
          // Optionally, show an error to the user
        }
      } else {
        print('No arguments passed');
        // Handle the case where no arguments are passed (optional)
      }
    });
  }

  Future<void> fetchFolders(String url) async {
    try {
      final response = await http
          .get(Uri.parse("https://mominbeledcisi.az/$url/folders.json"));
      if (response.statusCode == 200) {
        List<dynamic> folders = json.decode(response.body);
        setState(() {
          folderNames = List<String>.from(folders);
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load folder names');
      }
    } catch (e) {
      String? url = ModalRoute.of(context)?.settings.arguments as String?;
      controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..enableZoom(false)
        ..setUserAgent("Mozilla/5.0 (Linux; Android 10; Mobile; rv:86.0) Gecko/86.0 Firefox/86.0")
        ..setNavigationDelegate(
          NavigationDelegate(
            onProgress: (int progress) {

            },
            onPageStarted: (String url) {

            },
            onPageFinished: (String url) async {
              controller.runJavaScript(
                  "var head = document.getElementsByTagName('head')[0];"
                      "if (!head) { head = document.createElement('head'); document.documentElement.insertBefore(head, document.body);}"
                      "var meta = document.createElement('meta');"
                      "meta.name = 'viewport';"
                      "meta.content = 'width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no';"
                      "document.getElementsByTagName('head')[0].appendChild(meta);"
              );
            },
            onHttpError: (HttpResponseError error) {

            },
            onWebResourceError: (WebResourceError error) {
              setState(() {
                _hasError = true;
              });
            },
            onNavigationRequest: (NavigationRequest request) {
              if (request.url.startsWith('https://www.youtube.com/')) {
                return NavigationDecision.prevent;
              }
              return NavigationDecision.navigate;
            },
          ),
        )
        ..loadRequest(Uri.parse('https://mominbeledcisi.az/$jsonUrl/e.html'),
          headers: {
            "User-Agent": "Mozilla/5.0 (Linux; Android 10; Mobile; rv:86.0) Gecko/86.0 Firefox/86.0",
          },);
      setState(() {
        isLoading = false;
        isJSON = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    String? url = ModalRoute.of(context)?.settings.arguments as String?;
    String lastSubItem = url!.split('/').last;
    return Scaffold(
        appBar: AppBar(
          title: Text(""),
        ),
        persistentFooterButtons: [
          Center(
            child: ElevatedButton(
                onPressed: () {
                  launchUrl(Uri.parse(link));
                  },
                child: Text("Ətraflı")),
          )
        ],
        body: isLoading
            ? Center(child: CircularProgressIndicator())
            : (isJSON)
            ? ListView.builder(
          itemCount: folderNames.length,
          itemBuilder: (context, index) {
            return Container(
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
                    child: Text(folderNames[index],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),),
                  ),
                  onTap: () {
                    Navigator.pushNamed(context, '/StoryPage', arguments: "$url/"+folderNames[index]);
                  },
                ));
          },
        )
            : Stack(
          children: [
            _hasError
                ?
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error, size: 80, color: Colors.red),
                  SizedBox(height: 16),
                  Text(
                    "Xəta baş verdi. İnternet bağlantınızı yoxlayın.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, color: Colors.black87),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () async {
                      setState(() {
                        _hasError = false;
                      });
                      controller.reload();
                    },
                    child: Text("Yenidən Yüklə"),
                  ),
                ],
              ),
            )
                : WebViewWidget(controller: controller)
          ],
        ));
  }
}
