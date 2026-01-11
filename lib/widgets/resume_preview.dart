

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resumeats/models/resume_data.dart';
import 'package:resumeats/providers/resume_provider.dart';

class ResumePreview extends StatelessWidget {
  const ResumePreview({super.key});

  @override
  Widget build(BuildContext context) {
    final resumeProvider = Provider.of<ResumeProvider>(context);
    final resumeData = resumeProvider.resumeData;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context, resumeData),
            const SizedBox(height: 16),
            _buildSectionTitle(context, 'Summary'),
            Text(resumeData.summary),
            const SizedBox(height: 16),
            _buildSectionTitle(context, 'Work Experience'),
            ..._buildWorkExperience(resumeData.workExperience),
            const SizedBox(height: 16),
            _buildSectionTitle(context, 'Education'),
            ..._buildEducation(resumeData.education),
            const SizedBox(height: 16),
            _buildSectionTitle(context, 'Skills'),
            Text(resumeData.skills.join(', ')),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ResumeData resumeData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          resumeData.name,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            if (resumeData.email.isNotEmpty) ...[
              const Icon(Icons.email, size: 16),
              const SizedBox(width: 4),
              Text(resumeData.email),
              const SizedBox(width: 16),
            ],
            if (resumeData.phoneNumber.isNotEmpty) ...[
              const Icon(Icons.phone, size: 16),
              const SizedBox(width: 4),
              Text(resumeData.phoneNumber),
            ],
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            if (resumeData.linkedin.isNotEmpty) ...[
              const Icon(Icons.link, size: 16),
              const SizedBox(width: 4),
              Text(resumeData.linkedin),
              const SizedBox(width: 16),
            ],
            if (resumeData.github.isNotEmpty) ...[
              const Icon(Icons.code, size: 16),
              const SizedBox(width: 4),
              Text(resumeData.github),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const Divider(),
        const SizedBox(height: 8),
      ],
    );
  }

  List<Widget> _buildWorkExperience(List<WorkExperience> experiences) {
    return experiences.map((experience) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  experience.position,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '${experience.startDate} - ${experience.endDate}',
                  style: const TextStyle(fontStyle: FontStyle.italic),
                ),
              ],
            ),
            Text(experience.company),
            const SizedBox(height: 4),
            Text(experience.description),
          ],
        ),
      );
    }).toList();
  }

  List<Widget> _buildEducation(List<Education> educations) {
    return educations.map((education) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  education.degree,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '${education.startDate} - ${education.endDate}',
                  style: const TextStyle(fontStyle: FontStyle.italic),
                ),
              ],
            ),
            Text(education.school),
            if (education.gpa.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text('GPA: ${education.gpa}'),
            ],
          ],
        ),
      );
    }).toList();
  }
}
