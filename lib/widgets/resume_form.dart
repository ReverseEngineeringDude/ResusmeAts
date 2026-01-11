import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resumeats/providers/resume_provider.dart';

class ResumeForm extends StatefulWidget {
  const ResumeForm({super.key});

  @override
  State<ResumeForm> createState() => _ResumeFormState();
}

class _ResumeFormState extends State<ResumeForm> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final resumeProvider = Provider.of<ResumeProvider>(context);
    final resumeData = resumeProvider.resumeData;

    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            TextFormField(
              initialValue: resumeData.name,
              decoration: const InputDecoration(labelText: 'Name'),
              onChanged: (value) {
                resumeProvider.updateResumeData(resumeData..name = value);
              },
            ),
            TextFormField(
              initialValue: resumeData.email,
              decoration: const InputDecoration(labelText: 'Email'),
              onChanged: (value) {
                resumeProvider.updateResumeData(resumeData..email = value);
              },
            ),
            TextFormField(
              initialValue: resumeData.phoneNumber,
              decoration: const InputDecoration(labelText: 'Phone Number'),
              onChanged: (value) {
                resumeProvider.updateResumeData(
                  resumeData..phoneNumber = value,
                );
              },
            ),
            TextFormField(
              initialValue: resumeData.linkedin,
              decoration: const InputDecoration(labelText: 'LinkedIn'),
              onChanged: (value) {
                resumeProvider.updateResumeData(resumeData..linkedin = value);
              },
            ),
            TextFormField(
              initialValue: resumeData.github,
              decoration: const InputDecoration(labelText: 'GitHub'),
              onChanged: (value) {
                resumeProvider.updateResumeData(resumeData..github = value);
              },
            ),
            TextFormField(
              initialValue: resumeData.summary,
              decoration: const InputDecoration(labelText: 'Summary'),
              maxLines: 5,
              onChanged: (value) {
                resumeProvider.updateResumeData(resumeData..summary = value);
              },
            ),
            const SizedBox(height: 16),
            Text(
              'Work Experience',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            ..._buildWorkExperienceForms(resumeProvider),
            TextButton(
              onPressed: () {
                resumeProvider.addWorkExperience();
              },
              child: const Text('Add Work Experience'),
            ),
            const SizedBox(height: 16),
            Text('Education', style: Theme.of(context).textTheme.titleLarge),
            ..._buildEducationForms(resumeProvider),
            TextButton(
              onPressed: () {
                resumeProvider.addEducation();
              },
              child: const Text('Add Education'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              initialValue: resumeData.skills.join(', '),
              decoration: const InputDecoration(
                labelText: 'Skills (comma-separated)',
              ),
              onChanged: (value) {
                resumeProvider.updateResumeData(
                  resumeData
                    ..skills = value.split(',').map((e) => e.trim()).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildWorkExperienceForms(ResumeProvider resumeProvider) {
    return List.generate(resumeProvider.resumeData.workExperience.length, (
      index,
    ) {
      final experience = resumeProvider.resumeData.workExperience[index];
      return Card(
        margin: const EdgeInsets.symmetric(vertical: 8),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextFormField(
                initialValue: experience.company,
                decoration: const InputDecoration(labelText: 'Company'),
                onChanged: (value) {
                  experience.company = value;
                  resumeProvider.updateWorkExperience(index, experience);
                },
              ),
              TextFormField(
                initialValue: experience.position,
                decoration: const InputDecoration(labelText: 'Position'),
                onChanged: (value) {
                  experience.position = value;
                  resumeProvider.updateWorkExperience(index, experience);
                },
              ),
              TextFormField(
                initialValue: experience.startDate,
                decoration: const InputDecoration(labelText: 'Start Date'),
                onChanged: (value) {
                  experience.startDate = value;
                  resumeProvider.updateWorkExperience(index, experience);
                },
              ),
              TextFormField(
                initialValue: experience.endDate,
                decoration: const InputDecoration(labelText: 'End Date'),
                onChanged: (value) {
                  experience.endDate = value;
                  resumeProvider.updateWorkExperience(index, experience);
                },
              ),
              TextFormField(
                initialValue: experience.description,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 3,
                onChanged: (value) {
                  experience.description = value;
                  resumeProvider.updateWorkExperience(index, experience);
                },
              ),
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () {
                  resumeProvider.removeWorkExperience(index);
                },
              ),
            ],
          ),
        ),
      );
    });
  }

  List<Widget> _buildEducationForms(ResumeProvider resumeProvider) {
    return List.generate(resumeProvider.resumeData.education.length, (index) {
      final education = resumeProvider.resumeData.education[index];
      return Card(
        margin: const EdgeInsets.symmetric(vertical: 8),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextFormField(
                initialValue: education.school,
                decoration: const InputDecoration(labelText: 'School'),
                onChanged: (value) {
                  education.school = value;
                  resumeProvider.updateEducation(index, education);
                },
              ),
              TextFormField(
                initialValue: education.degree,
                decoration: const InputDecoration(labelText: 'Degree'),
                onChanged: (value) {
                  education.degree = value;
                  resumeProvider.updateEducation(index, education);
                },
              ),
              TextFormField(
                initialValue: education.startDate,
                decoration: const InputDecoration(labelText: 'Start Date'),
                onChanged: (value) {
                  education.startDate = value;
                  resumeProvider.updateEducation(index, education);
                },
              ),
              TextFormField(
                initialValue: education.endDate,
                decoration: const InputDecoration(labelText: 'End Date'),
                onChanged: (value) {
                  education.endDate = value;
                  resumeProvider.updateEducation(index, education);
                },
              ),
              TextFormField(
                initialValue: education.gpa,
                decoration: const InputDecoration(labelText: 'GPA'),
                onChanged: (value) {
                  education.gpa = value;
                  resumeProvider.updateEducation(index, education);
                },
              ),
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () {
                  resumeProvider.removeEducation(index);
                },
              ),
            ],
          ),
        ),
      );
    });
  }
}
