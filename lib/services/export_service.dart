import 'dart:io';
import 'package:docx_template/docx_template.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:resumeats/models/resume_data.dart';

class ExportService {
  Future<void> exportToDocx(ResumeData resumeData) async {
    final byteData = await rootBundle.load('assets/resume_template.docx');
    final templateBytes = byteData.buffer.asUint8List();

    final content = Content();
    content.add(TextContent('name', resumeData.name));
    content.add(TextContent('email', resumeData.email));
    content.add(TextContent('phone_number', resumeData.phoneNumber));
    content.add(TextContent('linkedin', resumeData.linkedin));
    content.add(TextContent('github', resumeData.github));
    content.add(TextContent('summary', resumeData.summary));
    content.add(
      TableContent(
        'work_experience',
        resumeData.workExperience
            .map(
              (exp) => RowContent(
                [
                      TextContent('position', exp.position),
                      TextContent('company', exp.company),
                      TextContent('start_date', exp.startDate),
                      TextContent('end_date', exp.endDate),
                      TextContent('description', exp.description),
                    ]
                    as Map<String, Content>?,
              ),
            )
            .toList(),
      ),
    );
    content.add(
      TableContent(
        'education',
        resumeData.education
            .map(
              (edu) => RowContent(
                [
                      TextContent('degree', edu.degree),
                      TextContent('school', edu.school),
                      TextContent('start_date', edu.startDate),
                      TextContent('end_date', edu.endDate),
                      TextContent('gpa', edu.gpa),
                    ]
                    as Map<String, Content>?,
              ),
            )
            .toList(),
      ),
    );
    content.add(TextContent('skills', resumeData.skills.join(', ')));

    final docx = await DocxTemplate.fromBytes(templateBytes);
    final generatedDocx = await docx.generate(content);

    if (generatedDocx != null) {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/resume.docx');
      await file.writeAsBytes(generatedDocx);
    }
  }
}
