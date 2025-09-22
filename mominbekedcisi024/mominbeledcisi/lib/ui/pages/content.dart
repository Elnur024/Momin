import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'dart:convert';
import 'package:just_audio/just_audio.dart';

class ContentPage extends StatefulWidget {
  const ContentPage({super.key});

  @override
  State<ContentPage> createState() => _ContentPageState();
}

class _ContentPageState extends State<ContentPage> {
  List<String> folderNames = [];
  bool isLoading = true;
  bool isJSON = true;
  String? jsonUrl;
  late final WebViewController controller;
  bool _hasError = false;
  bool _mp3Visible = false;
  bool _mp3Exists = true;

  final AudioPlayer _audioPlayer = AudioPlayer();
  bool isPlaying = false;

  @override
  void initState() {
    super.initState();

    // Fetch the folders once the screen is loaded
    WidgetsBinding.instance.addPostFrameCallback((_) {

      // Get the URL from the passed arguments
      jsonUrl = ModalRoute.of(context)?.settings.arguments as String?;
      if (jsonUrl != null) {
        fetchFolders(jsonUrl!);
        _audioPlayer.setUrl("https://mominbeledcisi.az/${jsonUrl}/e.mp3");
      }
    });
  }

  void _togglePlayPause() async {
    if (_audioPlayer.playing) {
      setState(() async {
        await _audioPlayer.pause();
      });
    } else {
      setState(() async {
        await _audioPlayer.play();
      });

    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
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
              if (!request.url.startsWith('https://mominbeledcisi.az/')) {
                launchUrl(Uri.parse(request.url));
              }
              return NavigationDecision.navigate;
            },
          ),
        )
        ..loadRequest(Uri.parse('https://mominbeledcisi.az/$url/e.html'),
            headers: {
          "User-Agent": "Mozilla/5.0 (Linux; Android 10; Mobile; rv:86.0) Gecko/86.0 Firefox/86.0",
          },);
      setState(() {
        isLoading = false;
        isJSON = false;
      });

      final response = await http.head(Uri.parse("https://mominbeledcisi.az/$url/e.mp3"));
      if (response.statusCode == 200) {
        setState(() {
          _mp3Exists = true;
        });
/*        final response = await http
            .get(Uri.parse("https://mominbeledcisi.az/$url/e.mp3"));
        if(response.statusCode == 200) {
          setState(() {
            _mp3Visible = true;
          });
        }*/
      } else {
        setState(() {
          _mp3Exists = false;
        });
      }

    }
  }

  @override
  Widget build(BuildContext context) {
    String? url = ModalRoute.of(context)?.settings.arguments as String?;
    String lastSubItem = url!.split('/').last;
    return Scaffold(
        appBar: AppBar(
          title: Text(lastSubItem??"Yüklənir"),
        ),
        bottomNavigationBar: (isJSON)
            ?Container(height: 2,)
            : _mp3Exists
        ? Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          color: Color(0xFF500303),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: Icon(
                  _audioPlayer.playing ? Icons.pause : Icons.play_arrow,
                  color: Colors.white,
                ),
                onPressed: _togglePlayPause,
              ),
              Expanded(
                child: Text(
                  _audioPlayer.playing?"Səsləndirilir...":"Səsləndir",
                  style: TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
              IconButton(
                icon: Icon(Icons.stop, color: Colors.white),
                onPressed: () async {
                  await _audioPlayer.stop();
                },
              ),
            ],
          ),
        )
        : Container(height: 2,),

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
                          Navigator.pushNamed(context, '/contentPage', arguments: "$url/"+folderNames[index]);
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
