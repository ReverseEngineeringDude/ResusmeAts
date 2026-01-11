
class ResumeData {
  String name;
  String email;
  String phoneNumber;
  String linkedin;
  String github;
  String summary;
  List<WorkExperience> workExperience;
  List<Education> education;
  List<String> skills;

  ResumeData({
    this.name = '',
    this.email = '',
    this.phoneNumber = '',
    this.linkedin = '',
    this.github = '',
    this.summary = '',
    this.workExperience = const [],
    this.education = const [],
    this.skills = const [],
  });
}

class WorkExperience {
  String company;
  String position;
  String startDate;
  String endDate;
  String description;

  WorkExperience({
    this.company = '',
    this.position = '',
    this.startDate = '',
    this.endDate = '',
    this.description = '',
  });
}

class Education {
  String school;
  String degree;
  String startDate;
  String endDate;
  String gpa;

  Education({
    this.school = '',
    this.degree = '',
    this.startDate = '',
    this.endDate = '',
    this.gpa = '',
  });
}
