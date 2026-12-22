import 'package:web/web.dart' as web;

/// Triggers a browser download of the hosted CV PDF in `web/`.
void downloadCv() {
  final anchor = web.HTMLAnchorElement()
    ..href = 'Ahmed_Khaled_CV.pdf'
    ..download = 'Ahmed_Khaled_CV.pdf';
  web.document.body!.append(anchor);
  anchor.click();
  anchor.remove();
}
