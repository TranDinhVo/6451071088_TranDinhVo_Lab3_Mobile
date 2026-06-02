class Profile {
  final int? id;
  final String name;
  final String email;
  final String location;
  final String followers;
  final String following;
  final String avatarUrl;
  final String aboutMe;

  Profile({
    this.id,
    required this.name,
    required this.email,
    required this.location,
    required this.followers,
    required this.following,
    required this.avatarUrl,
    required this.aboutMe,
  });

  Profile copyWith({
    int? id,
    String? name,
    String? email,
    String? location,
    String? followers,
    String? following,
    String? avatarUrl,
    String? aboutMe,
  }) {
    return Profile(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      location: location ?? this.location,
      followers: followers ?? this.followers,
      following: following ?? this.following,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      aboutMe: aboutMe ?? this.aboutMe,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      'location': location,
      'followers': followers,
      'following': following,
      'avatar_url': avatarUrl,
      'about_me': aboutMe,
    };
  }

  factory Profile.fromMap(Map<String, dynamic> map) {
    return Profile(
      id: map['id'] as int?,
      name: map['name'] as String? ?? '',
      email: map['email'] as String? ?? '',
      location: map['location'] as String? ?? '',
      followers: map['followers'] as String? ?? '0',
      following: map['following'] as String? ?? '0',
      avatarUrl: map['avatar_url'] as String? ?? '',
      aboutMe: map['about_me'] as String? ?? '',
    );
  }
}

class WorkExperience {
  final int? id;
  final int profileId;
  final String role;
  final String company;
  final String duration;

  WorkExperience({
    this.id,
    required this.profileId,
    required this.role,
    required this.company,
    required this.duration,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'profile_id': profileId,
      'role': role,
      'company': company,
      'duration': duration,
    };
  }

  factory WorkExperience.fromMap(Map<String, dynamic> map) {
    return WorkExperience(
      id: map['id'] as int?,
      profileId: map['profile_id'] as int,
      role: map['role'] as String? ?? '',
      company: map['company'] as String? ?? '',
      duration: map['duration'] as String? ?? '',
    );
  }
}

class Education {
  final int? id;
  final int profileId;
  final String degree;
  final String school;
  final String duration;

  Education({
    this.id,
    required this.profileId,
    required this.degree,
    required this.school,
    required this.duration,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'profile_id': profileId,
      'degree': degree,
      'school': school,
      'duration': duration,
    };
  }

  factory Education.fromMap(Map<String, dynamic> map) {
    return Education(
      id: map['id'] as int?,
      profileId: map['profile_id'] as int,
      degree: map['degree'] as String? ?? '',
      school: map['school'] as String? ?? '',
      duration: map['duration'] as String? ?? '',
    );
  }
}

class Skill {
  final int? id;
  final int profileId;
  final String name;

  Skill({
    this.id,
    required this.profileId,
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'profile_id': profileId,
      'name': name,
    };
  }

  factory Skill.fromMap(Map<String, dynamic> map) {
    return Skill(
      id: map['id'] as int?,
      profileId: map['profile_id'] as int,
      name: map['name'] as String? ?? '',
    );
  }
}

class Language {
  final int? id;
  final int profileId;
  final String name;

  Language({
    this.id,
    required this.profileId,
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'profile_id': profileId,
      'name': name,
    };
  }

  factory Language.fromMap(Map<String, dynamic> map) {
    return Language(
      id: map['id'] as int?,
      profileId: map['profile_id'] as int,
      name: map['name'] as String? ?? '',
    );
  }
}

class Appreciation {
  final int? id;
  final int profileId;
  final String title;
  final String subtitle;
  final String year;

  Appreciation({
    this.id,
    required this.profileId,
    required this.title,
    required this.subtitle,
    required this.year,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'profile_id': profileId,
      'title': title,
      'subtitle': subtitle,
      'year': year,
    };
  }

  factory Appreciation.fromMap(Map<String, dynamic> map) {
    return Appreciation(
      id: map['id'] as int?,
      profileId: map['profile_id'] as int,
      title: map['title'] as String? ?? '',
      subtitle: map['subtitle'] as String? ?? '',
      year: map['year'] as String? ?? '',
    );
  }
}

class Resume {
  final int? id;
  final int profileId;
  final String fileName;
  final String fileSize;
  final String dateAdded;

  Resume({
    this.id,
    required this.profileId,
    required this.fileName,
    required this.fileSize,
    required this.dateAdded,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'profile_id': profileId,
      'file_name': fileName,
      'file_size': fileSize,
      'date_added': dateAdded,
    };
  }

  factory Resume.fromMap(Map<String, dynamic> map) {
    return Resume(
      id: map['id'] as int?,
      profileId: map['profile_id'] as int,
      fileName: map['file_name'] as String? ?? '',
      fileSize: map['file_size'] as String? ?? '',
      dateAdded: map['date_added'] as String? ?? '',
    );
  }
}
