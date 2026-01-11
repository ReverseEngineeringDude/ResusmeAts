
import 'package:flutter/material.dart';
import 'package:resumeats/screens/pdf_preview_screen.dart';
import 'package:resumeats/widgets/resume_form.dart';
import 'package:resumeats/widgets/resume_preview.dart';

class ResumeBuilderScreen extends StatefulWidget {
  const ResumeBuilderScreen({super.key});

  @override
  State<ResumeBuilderScreen> createState() => _ResumeBuilderScreenState();
}

class _ResumeBuilderScreenState extends State<ResumeBuilderScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume Builder'),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PdfPreviewScreen(),
                ),
              );
            },
            child: const Text('Preview & Export'),
          ),
        ],
      ),
      body: Row(
        children: const [
          // Resume Form
          Expanded(
            child: ResumeForm(),
          ),
          // Resume Preview
          Expanded(
            child: ResumePreview(),
          ),
        ],
      ),
    );
  }
}
