
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resumeats/providers/resume_provider.dart';
import 'package:resumeats/screens/resume_builder_screen.dart';

void main() {
  runApp(const ResumeAtsApp());
}

class ResumeAtsApp extends StatelessWidget {
  const ResumeAtsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ResumeProvider(),
      child: MaterialApp(
        title: 'ResumeATS',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const ResumeBuilderScreen(),
      ),
    );
  }
}

