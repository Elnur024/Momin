import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

class DonatePage extends StatefulWidget {
  const DonatePage({super.key});

  @override
  State<DonatePage> createState() => _DonatePageState();
}


class _DonatePageState extends State<DonatePage> {
  late final WebViewController controller;

  @override
  void initState() {
    webviewController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return /*SingleChildScrollView(
        child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(children: [
              // Scrolling marquee-like effect
              Container(
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Center(
                      child: Text(
                        'PROGRAMA DƏSTƏK',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                    ),
                    children: [
                      TextSpan(text: 'Salam Əziz Müsəlman '),
                      TextSpan(
                          text: 'Bacı və Qardaşlar!',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              Center(
                child: Text(
                  '"Mömin Bələdçisi" mobil tətbiqinin daimi fəaliyyəti və görünüş xərcləri üçün dəstək ola bilərsiniz👇',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18),
                ),
              ),
              SizedBox(height: 10),
              // Table with buttons
              Container(
                color: Color(0xFFED4A4A),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        'AVTOMATİK ÖDƏNİŞ ÜÇÜN⬇️',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 5),
                      Text(
                        '(Kapital Bank müştəriləri)',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () {
                          launchUrl(Uri.parse(
                              'https://birbank.az/qp?t=2&amp;id=2CC23AC0A338DEADE0630100007F290F'));
                        },
                        child: Text('DƏSTƏK OL'),
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.red),
                        ),
                      Divider(color: Colors.white),
                      SizedBox(height: 10),
                      Text(
                        'Kapital Bank müştərisi olmayanlar',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () {
                          launchUrl(Uri.parse(
                              'https://birbank.az/qp?t=2&id=E53E0390D69EA3A2E0530100007F3FA8'));
                        },
                        child: Text('DƏSTƏK OL (Link)'),
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Divider(),
              Center(
                child: Column(
                  children: [
                    Text(
                      '👇Kapital Bank👇',
                      style: TextStyle(fontSize: 18, color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      '💳4169 7388 9523 9642💳',
                      style: TextStyle(fontSize: 18, color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              Divider(),
              Center(
                child: Text(
                  'PROGRAMA MADDİ DƏSTƏK ETMƏK İSTƏYƏNLƏRİN NƏZƏRİNƏ.\nDƏSTƏK OLUNAN PULLAR HARA XƏRCLƏNİR VƏ NƏYƏ SƏRF EDİLİR?',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 17),
                ),
              ),
              SizedBox(height: 10),
              Center(
                child: Text(
                  '1. GOOGLE REKLAMLARI yayımdan qaldırırıq.\n2. Programda Dizayn və Yeniliklərə sərf edilir.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 17),
                ),
              ),
              SizedBox(height: 10),
              Center(
                child: Text(
                  'Bizə dəstək olan hər kəsə təşəkkür edirik\nHörmətlə: Mömin Bələdçisi',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18),
                ),
              ),
              Divider(),
              Center(
                child: Text(
                  'Əmin olmaq üçün Whatsapp nömrəmizə müraciət edə bilərsiniz.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14),
                ),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  launchUrl(Uri.parse('https://wa.me/994556607015'));
                },
                child: Text('055 660 70 15'),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white, backgroundColor: Colors.green,
                ),
              ),
            ])));*/
      WebViewWidget(controller: controller);

  }

  void webviewController() {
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

          },
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith('https://mominbeledcisi.az/')) {
              return NavigationDecision.navigate;
            }
            launchUrl(Uri.parse(request.url));
            return NavigationDecision.prevent;
          },
        ),
      )
      ..loadHtmlString('''<!DOCTYPE html>
<html lang="az">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Proqrama Dəstək</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f5f5;
            color: #333;
        }

        marquee {
            font-size: 18px;
            font-weight: bold;
            color: #ed4a4a;
            background-color: #fff;
            padding: 10px;
            border: 1px solid #ed4a4a;
            border-radius: 5px;
            margin: 20px auto;
            display: block;
            width: 90%;
            box-shadow: 0px 3px 6px rgba(0, 0, 0, 0.16);
        }

        .container {
            text-align: center;
            padding: 20px;
        }

        .title {
            font-size: 24px;
            font-weight: bold;
            color: #ed4a4a;
        }

        .support-box {
            background-color: #ed4a4a;
            color: #fff;
            padding: 20px;
            margin: 20px auto;
            border-radius: 10px;
            width: 90%;
            max-width: 500px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .support-box:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.3);
        }

        .support-box a {
            color: #fff;
            text-decoration: none;
            font-size: 18px;
            font-weight: bold;
            display: inline-block;
            padding: 10px 20px;
            margin: 10px 0;
            background-color: #007bff;
            border-radius: 5px;
            transition: background-color 0.3s, transform 0.3s;
        }

        .support-box a:hover {
            background-color: #0056b3;
            transform: scale(1.05);
        }

        .card {
            background-color: #fff;
            padding: 20px;
            border-radius: 10px;
            margin: 20px auto;
            box-shadow: 0px 3px 6px rgba(0, 0, 0, 0.16);
            width: 90%;
            max-width: 700px;
        }

        .card strong {
            color: #ed4a4a;
        }

        .whatsapp {
            color: #008000;
            font-size: 24px;
            font-weight: bold;
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            border: 2px solid #008000;
            border-radius: 5px;
            text-decoration: none;
            box-shadow: 0px 3px 6px rgba(0, 0, 0, 0.16);
            transition: background-color 0.3s, color 0.3s;
        }

        .whatsapp:hover {
            background-color: #008000;
            color: #fff;
        }

        .number {
            font-size: 36px;
            font-weight: bold;
            color: #008000;
        }

        hr {
            border: 0;
            height: 1px;
            background-color: #ddd;
            margin: 20px auto;
            width: 90%;
        }

        @media (max-width: 600px) {
            .support-box, .card {
                width: 90%;
            }
        }
    </style>
</head>
<body>
<p style="text-align: center;"><marquee>PROGRAMA DƏSTƏK</marquee></p>
<div class="container" style="text-align: center;">
<p class="title">Salam Əziz Müsəlman Bacı və Qardaşlar!</p>
<p><strong>"Mömin Bələdçisi" mobil tətbiqinin daimi fəaliyyəti və görünüş xərcləri üçün dəstək ola bilərsiniz👇</strong></p>
</div>
<div class="support-box" style="text-align: center;">
<p><strong>⬇️DƏSTƏK ÜÇÜN KİLİK EDİN⬇️</strong></p>
<a href="https://birbank.az/qp?t=2&amp;id=2CC23AC0A338DEADE0630100007F290F" target="_blank" rel="noopener">DƏSTƏK OL</a></div>
<div class="card" style="text-align: center;">
<p><strong>və ya</strong></p>
<p><strong>Kapital Bank Kart Nömrəsi:</strong></p>
<p><span style="font-size: 18pt;">💳 4169 7388 4060 8297 💳</span></p>
<hr />
<p>PROGRAMA MADDİ DƏSTƏK ETMƏK İSTƏYƏNLƏRİN NƏZƏRİNƏ.</p>
<p>DƏSTƏK OLUNAN PULLAR HARA XƏRCLƏNİR VƏ NƏYƏ SƏRF EDİLİR?</p>
<p><strong>1.</strong> Google reklamları qaldırılır.</p>
<p><strong>2.</strong> Dizayn və yeniliklərə sərf edilir.</p>
<p>Bizə dəstək olan hər kəsə təşəkkür edirik.</p>
<p>Hörmətlə: Mömin Bələdçisi</p>
</div>
<div class="container" style="text-align: center;">
<p><em>Əmin olmaq üçün WhatsApp nömrəmizə müraciət edə bilərsiniz.</em></p>
<p>👇Nömrəyə toxunaraq WhatsApp-a yönlənin👇</p>
<a href="https://wa.me/994556607015" class="whatsapp" target="_blank" rel="noopener">055 660 70 15</a></div>
</body>
</html>''');
  }
}
