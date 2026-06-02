import 'package:flutter/material.dart';
import '../models/profile_models.dart';
import '../services/database_helper.dart';

class ProfileProvider with ChangeNotifier {
  Profile? _profile;
  List<WorkExperience> _workExperiences = [];
  List<Education> _educations = [];
  List<Skill> _skills = [];
  List<Language> _languages = [];
  List<Appreciation> _appreciations = [];
  List<Resume> _resumes = [];
  bool _isLoading = true;

  // Getters
  Profile? get profile => _profile;
  List<WorkExperience> get workExperiences => _workExperiences;
  List<Education> get educations => _educations;
  List<Skill> get skills => _skills;
  List<Language> get languages => _languages;
  List<Appreciation> get appreciations => _appreciations;
  List<Resume> get resumes => _resumes;
  bool get isLoading => _isLoading;

  // Load All Data
  Future<void> loadProfileData() async {
    _isLoading = true;
    notifyListeners();

    try {
      _profile = await DatabaseHelper.instance.getProfile();
      if (_profile != null) {
        final profileId = _profile!.id!;
        _workExperiences = await DatabaseHelper.instance.getWorkExperiences(profileId);
        _educations = await DatabaseHelper.instance.getEducations(profileId);
        _skills = await DatabaseHelper.instance.getSkills(profileId);
        _languages = await DatabaseHelper.instance.getLanguages(profileId);
        _appreciations = await DatabaseHelper.instance.getAppreciations(profileId);
        _resumes = await DatabaseHelper.instance.getResumes(profileId);
      }
    } catch (e) {
      debugPrint("Error loading profile: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // --- Profile CRUD Operations ---
  Future<void> updateProfile({
    required String name,
    required String location,
    required String email,
    required String aboutMe,
    String? avatarUrl,
  }) async {
    if (_profile == null) return;
    final updated = _profile!.copyWith(
      name: name,
      location: location,
      email: email,
      aboutMe: aboutMe,
      avatarUrl: avatarUrl,
    );
    await DatabaseHelper.instance.updateProfile(updated);
    await loadProfileData();
  }

  // --- Work Experience CRUD Operations ---
  Future<void> addWorkExperience(String role, String company, String duration) async {
    if (_profile == null) return;
    final work = WorkExperience(
      profileId: _profile!.id!,
      role: role,
      company: company,
      duration: duration,
    );
    await DatabaseHelper.instance.insertWorkExperience(work);
    await loadProfileData();
  }

  Future<void> updateWorkExperience(int id, String role, String company, String duration) async {
    if (_profile == null) return;
    final work = WorkExperience(
      id: id,
      profileId: _profile!.id!,
      role: role,
      company: company,
      duration: duration,
    );
    await DatabaseHelper.instance.updateWorkExperience(work);
    await loadProfileData();
  }

  Future<void> deleteWorkExperience(int id) async {
    await DatabaseHelper.instance.deleteWorkExperience(id);
    await loadProfileData();
  }

  // --- Education CRUD Operations ---
  Future<void> addEducation(String degree, String school, String duration) async {
    if (_profile == null) return;
    final edu = Education(
      profileId: _profile!.id!,
      degree: degree,
      school: school,
      duration: duration,
    );
    await DatabaseHelper.instance.insertEducation(edu);
    await loadProfileData();
  }

  Future<void> updateEducation(int id, String degree, String school, String duration) async {
    if (_profile == null) return;
    final edu = Education(
      id: id,
      profileId: _profile!.id!,
      degree: degree,
      school: school,
      duration: duration,
    );
    await DatabaseHelper.instance.updateEducation(edu);
    await loadProfileData();
  }

  Future<void> deleteEducation(int id) async {
    await DatabaseHelper.instance.deleteEducation(id);
    await loadProfileData();
  }

  // --- Skills CRUD Operations ---
  Future<void> updateSkills(List<String> skillNames) async {
    if (_profile == null) return;
    await DatabaseHelper.instance.replaceSkills(_profile!.id!, skillNames);
    await loadProfileData();
  }

  // --- Languages CRUD Operations ---
  Future<void> updateLanguages(List<String> langNames) async {
    if (_profile == null) return;
    await DatabaseHelper.instance.replaceLanguages(_profile!.id!, langNames);
    await loadProfileData();
  }

  // --- Appreciation CRUD Operations ---
  Future<void> addAppreciation(String title, String subtitle, String year) async {
    if (_profile == null) return;
    final app = Appreciation(
      profileId: _profile!.id!,
      title: title,
      subtitle: subtitle,
      year: year,
    );
    await DatabaseHelper.instance.insertAppreciation(app);
    await loadProfileData();
  }

  Future<void> updateAppreciation(int id, String title, String subtitle, String year) async {
    if (_profile == null) return;
    final app = Appreciation(
      id: id,
      profileId: _profile!.id!,
      title: title,
      subtitle: subtitle,
      year: year,
    );
    await DatabaseHelper.instance.updateAppreciation(app);
    await loadProfileData();
  }

  Future<void> deleteAppreciation(int id) async {
    await DatabaseHelper.instance.deleteAppreciation(id);
    await loadProfileData();
  }

  // --- Resume CRUD Operations ---
  Future<void> addResume(String fileName, String fileSize) async {
    if (_profile == null) return;
    final now = DateTime.now();
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final ampm = now.hour >= 12 ? 'pm' : 'am';
    final hour = now.hour > 12 ? now.hour - 12 : (now.hour == 0 ? 12 : now.hour);
    final minute = now.minute.toString().padLeft(2, '0');
    final formattedDate = "${now.day} ${months[now.month - 1]} ${now.year} at $hour:$minute $ampm";

    final resume = Resume(
      profileId: _profile!.id!,
      fileName: fileName,
      fileSize: fileSize,
      dateAdded: formattedDate,
    );
    await DatabaseHelper.instance.insertResume(resume);
    await loadProfileData();
  }

  Future<void> deleteResume(int id) async {
    await DatabaseHelper.instance.deleteResume(id);
    await loadProfileData();
  }
}
