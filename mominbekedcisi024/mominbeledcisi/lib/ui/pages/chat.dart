import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});
  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  bool isLoading = true;
  late final WebViewController controller;
  bool _hasError = false;

  @override
  void initState() async {
    super.initState();
    await fetchChat();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> fetchChat() async {
      controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..enableZoom(false)
        ..setNavigationDelegate(
          NavigationDelegate(
            onProgress: (int progress) {

            },
            onPageStarted: (String url) {

            },
            onPageFinished: (String url) async {
              setState(() {
                isLoading = false;
              });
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
        ..loadRequest(Uri.parse('https://mominbeledcisi.az/MÜZAKİRƏ/e.html'));
      setState(() {
        isLoading = false;
      });
  }
  @override
  Widget build(BuildContext context) {
    String? url = "MÜZAKİRƏ";
    return Scaffold(
        body: isLoading
            ? Center(child: CircularProgressIndicator())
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
