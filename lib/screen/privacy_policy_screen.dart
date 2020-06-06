import 'dart:convert';

import 'package:behend/provider/setting_provider.dart';
import 'package:behend/screen/home_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:html/dom.dart' as dom;
import 'package:flutter/services.dart' show rootBundle;
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';


class PrivacyPolicyScreen extends StatefulWidget{
  @override
  _PrivacyPolicyScreenState createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {

  WebViewController _controller;
  @override
  Widget build(BuildContext context) {

    return Consumer<SettingProvider>(
      builder: (BuildContext context, SettingProvider model, Widget child) {
        return Container(
          decoration: BoxDecoration(gradient: getLinerGradient(model),
          color: Colors.black

          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
              appBar:  AppBar(
              title: Text("Privacy Policy", style: AppFont.getCircular20Style()),
              centerTitle: true,
              backgroundColor: Colors.transparent,
              elevation: 0.0,
              iconTheme: IconThemeData(
                  color: AppColor.appGreyColor
              ),
            ),
            body: Center(
              child: Container(

                  width: MediaQuery.of(context).size.width * 0.9,
                decoration: BoxDecoration(
                    color: AppColor.appBackgroundColor,
                  borderRadius: BorderRadius.all(Radius.circular(14))
                ),
                  child: WebView(

                      initialUrl: 'about:blank',
                      onWebViewCreated: (WebViewController webViewController) {
                        _controller = webViewController;
                        getFileData();
                      }
                  )
              ),
            ),
          ),
        );
      },
    );
  }

  Future<String> getFileData() async {
    final text =  await rootBundle.loadString("assets/files/PoliticadeprivacidadPrivacyPolicyALSoftware.html");
    _controller.loadUrl( Uri.dataFromString(
        text,
        mimeType: 'text/html',
        encoding: Encoding.getByName('utf-8')
    ).toString());
  }



}