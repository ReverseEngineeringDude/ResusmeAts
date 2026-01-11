
import 'package:flutter/material.dart';
import 'package:resumeats/models/resume_data.dart';

class ResumeProvider with ChangeNotifier {
  ResumeData _resumeData = ResumeData(
    workExperience: [WorkExperience()],
    education: [Education()],
  );

  ResumeData get resumeData => _resumeData;

  void updateResumeData(ResumeData newData) {
    _resumeData = newData;
    notifyListeners();
  }

  void addWorkExperience() {
    _resumeData.workExperience.add(WorkExperience());
    notifyListeners();
  }

  void updateWorkExperience(int index, WorkExperience experience) {
    _resumeData.workExperience[index] = experience;
    notifyListeners();
  }

  void removeWorkExperience(int index) {
    _resumeData.workExperience.removeAt(index);
    notifyListeners();
  }

  void addEducation() {
    _resumeData.education.add(Education());
    notifyListeners();
  }

  void updateEducation(int index, Education education) {
    _resumeData.education[index] = education;
    notifyListeners();
  }

  void removeEducation(int index) {
    _resumeData.education.removeAt(index);
    notifyListeners();
  }
}
