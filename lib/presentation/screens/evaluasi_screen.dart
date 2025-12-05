import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sign_language_hijaiyah/shared/theme.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

class EvaluasiScreen extends StatefulWidget {
  const EvaluasiScreen({super.key});

  @override
  State<EvaluasiScreen> createState() => _EvaluasiPageState();
}

class _EvaluasiPageState extends State<EvaluasiScreen> {
  
  String? pdfPath;

  @override
  void initState() {
    super.initState();
    loadPdf();
  }

  void loadPdf() async {
    pdfPath = await loadPdfFromAssets();
    setState(() {});
  }

  Future<String> loadPdfFromAssets() async {
    final data = await rootBundle.load("assets/evaluasi.pdf");
    final bytes = data.buffer.asUint8List();

    final dir = await getTemporaryDirectory();
    final file = File("${dir.path}/evaluasi.pdf");

    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Evaluasi'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      backgroundColor: whiteColor,
      body: pdfPath == null
      ? Center(child: CircularProgressIndicator())
      : PDFView(
          filePath: pdfPath,
          enableSwipe: true,
          swipeHorizontal: true,
          backgroundColor: Colors.white,
          onError: (e) => print("ERROR: $e"),
          onPageError: (page, e) => print("PAGE ERROR: $page | $e"),
        ));
  }
}
