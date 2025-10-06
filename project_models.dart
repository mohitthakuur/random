class ProjectModel {
  final int id;
  final String name;
  final String projectType;
  final int? catId;
  final String? linkUrl;
  final String? image;

  ProjectModel({
    required this.id,
    required this.name,
    required this.projectType,
    this.catId,
    this.linkUrl,
    this.image,
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      id: json['id'],
      name: json['name'],
      projectType: json['project_type'],
      catId: json['cat_id'],
      linkUrl: json['link_url'],
      image: json['image'],
    );
  }
}

class ProjectDetailsModel {
  final int id;
  final String name;
  final String? exptType;
  final String projectType;
  final int? catId;
  final String? linkUrl;
  final String? seoTitle;
  final String? seoKeyword;
  final String? seoDesc;
  final String? image;
  final int status;
  final String? description;
  final int? yearsOfExpertise;
  final int? happyUsers;
  final int? verifiedServiceProviders;

  ProjectDetailsModel({
    required this.id,
    required this.name,
    this.exptType,
    required this.projectType,
    this.catId,
    this.linkUrl,
    this.seoTitle,
    this.seoKeyword,
    this.seoDesc,
    this.image,
    required this.status,
    this.description,
    this.yearsOfExpertise,
    this.happyUsers,
    this.verifiedServiceProviders,
  });

  factory ProjectDetailsModel.fromJson(Map<String, dynamic> json) {
    return ProjectDetailsModel(
      id: json['id'],
      name: json['name'],
      exptType: json['expt_type'],
      projectType: json['project_type'],
      catId: json['cat_id'],
      linkUrl: json['link_url'],
      seoTitle: json['seo_title'],
      seoKeyword: json['seo_keyword'],
      seoDesc: json['seo_desc'],
      image: json['image'],
      status: json['status'],
      description: json['description'],
      yearsOfExpertise: json['years_of_expertise'],
      happyUsers: json['happy_users'],
      verifiedServiceProviders: json['verified_service_providers'],
    );
  }
}

class ExpertiseModel {
  final int id;
  final String name;
  final String projectType;

  ExpertiseModel({
    required this.id,
    required this.name,
    required this.projectType,
  });

  factory ExpertiseModel.fromJson(Map<String, dynamic> json) {
    return ExpertiseModel(
      id: json['id'],
      name: json['name'],
      projectType: json['project_type'],
    );
  }
}

class ProjectExperienceResponse {
  final List<Expertise> experties;
  final List<ProjectExperience> projectExperiance;

  ProjectExperienceResponse({
    required this.experties,
    required this.projectExperiance,
  });

  factory ProjectExperienceResponse.fromJson(Map<String, dynamic> json) {
    return ProjectExperienceResponse(
      experties: List<Expertise>.from(
          json['data']['experties'].map((x) => Expertise.fromJson(x))
      ),
      projectExperiance: List<ProjectExperience>.from(
          json['data']['projectExperiance'].map((x) => ProjectExperience.fromJson(x))
      ),
    );
  }
}

class Expertise {
  final int id;
  final String name;
  final String projectType;

  Expertise({
    required this.id,
    required this.name,
    required this.projectType,
  });

  factory Expertise.fromJson(Map<String, dynamic> json) {
    return Expertise(
      id: json['id'],
      name: json['name'],
      projectType: json['project_type'],
    );
  }
}

class ProjectExperience {
  final int id;
  final String name;
  final String projectType;

  ProjectExperience({
    required this.id,
    required this.name,
    required this.projectType,
  });

  factory ProjectExperience.fromJson(Map<String, dynamic> json) {
    return ProjectExperience(
      id: json['id'],
      name: json['name'],
      projectType: json['project_type'],
    );
  }
}