// ignore_for_file: use_build_context_synchronously

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:printing/printing.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:provider/provider.dart';
import 'package:resumeats/models/resume_data.dart';
import 'package:resumeats/providers/resume_provider.dart';
import 'package:resumeats/services/export_service.dart';

class PdfPreviewScreen extends StatelessWidget {
  const PdfPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final resumeProvider = Provider.of<ResumeProvider>(context);
    final resumeData = resumeProvider.resumeData;
    final exportService = ExportService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('PDF Preview'),
        actions: [
          ElevatedButton(
            onPressed: () async {
              await exportService.exportToDocx(resumeData);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Resume exported as DOCX')),
              );
            },
            child: const Text('Export as DOCX'),
          ),
        ],
      ),
      body: PdfPreview(build: (format) => _generatePdf(format, resumeData)),
    );
  }

  Future<Uint8List> _generatePdf(
    PdfPageFormat format,
    ResumeData resumeData,
  ) async {
    final doc = pw.Document();

    doc.addPage(
      pw.Page(
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              _buildHeader(context, resumeData),
              pw.SizedBox(height: 16),
              _buildSectionTitle(context, 'Summary'),
              pw.Text(resumeData.summary),
              pw.SizedBox(height: 16),
              _buildSectionTitle(context, 'Work Experience'),
              ..._buildWorkExperience(resumeData.workExperience),
              pw.SizedBox(height: 16),
              _buildSectionTitle(context, 'Education'),
              ..._buildEducation(resumeData.education),
              pw.SizedBox(height: 16),
              _buildSectionTitle(context, 'Skills'),
              pw.Text(resumeData.skills.join(', ')),
            ],
          );
        },
      ),
    );

    return doc.save();
  }

  pw.Widget _buildHeader(pw.Context context, ResumeData resumeData) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(resumeData.name, style: pw.Theme.of(context).header0),
        pw.SizedBox(height: 8),
        pw.Row(
          children: [
            if (resumeData.email.isNotEmpty) ...[
              pw.Text(resumeData.email),
              pw.SizedBox(width: 16),
            ],
            if (resumeData.phoneNumber.isNotEmpty) ...[
              pw.Text(resumeData.phoneNumber),
            ],
          ],
        ),
        pw.SizedBox(height: 4),
        pw.Row(
          children: [
            if (resumeData.linkedin.isNotEmpty) ...[
              pw.Text(resumeData.linkedin),
              pw.SizedBox(width: 16),
            ],
            if (resumeData.github.isNotEmpty) ...[pw.Text(resumeData.github)],
          ],
        ),
      ],
    );
  }

  pw.Widget _buildSectionTitle(pw.Context context, String title) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(title, style: pw.Theme.of(context).header2),
        pw.Divider(),
        pw.SizedBox(height: 8),
      ],
    );
  }

  List<pw.Widget> _buildWorkExperience(List<WorkExperience> experiences) {
    return experiences.map((experience) {
      return pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 8.0),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  experience.position,
                  style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                ),
                pw.Text(
                  '${experience.startDate} - ${experience.endDate}',
                  style: pw.TextStyle(fontStyle: pw.FontStyle.italic),
                ),
              ],
            ),
            pw.Text(experience.company),
            pw.SizedBox(height: 4),
            pw.Text(experience.description),
          ],
        ),
      );
    }).toList();
  }

  List<pw.Widget> _buildEducation(List<Education> educations) {
    return educations.map((education) {
      return pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 8.0),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  education.degree,
                  style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                ),
                pw.Text(
                  '${education.startDate} - ${education.endDate}',
                  style: pw.TextStyle(fontStyle: pw.FontStyle.italic),
                ),
              ],
            ),
            pw.Text(education.school),
            if (education.gpa.isNotEmpty) ...[
              pw.SizedBox(height: 4),
              pw.Text('GPA: ${education.gpa}'),
            ],
          ],
        ),
      );
    }).toList();
  }
}
