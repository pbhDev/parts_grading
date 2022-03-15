import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class LaunchMyURL extends StatelessWidget {
  const LaunchMyURL({Key? key}) : super(key: key);
  final String _url =
      'https://www.a-r-a.org/uploads/1/2/0/8/120899140/ara-standard_and_codes.pdf';
  final String _urlShort = 'ARA Standards & Codes';
  @override
  Widget build(BuildContext context) {
    return TextButton(
      child: Text(_urlShort),
      onPressed: _launchURL,
    );
  }

  void _launchURL() async {
    if (await canLaunch(_url)) {
      await launch(
        _url,
        forceSafariVC: false, //true if insideApp iOS
        forceWebView: false, //true if insideApp Android
        enableJavaScript: false, //true if insideApp Android
      );
    } else {
      throw 'Could not launch $_urlShort';
    }
  }
}
