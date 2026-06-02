import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/profile_provider.dart';
import 'widgets/profile_header.dart';
import 'widgets/section_card.dart';
import 'widgets/edit_dialogs.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProfileProvider>(context);
    final profile = provider.profile;

    if (profile == null) {
      return const Scaffold(
        body: Center(child: Text('No Profile Data Available')),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header with back arrow activated
            ProfileHeader(
              profile: profile,
              isEditMode: true,
            ),

            const SizedBox(height: 12),

            // --- CLICKABLE GENERAL INFO CARD ---
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF130160).withOpacity(0.08)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tap to edit name, location, or email',
                          style: GoogleFonts.outfit(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFFFF9228),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          profile.name,
                          style: GoogleFonts.outfit(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF130160),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit, color: Color(0xFF130160)),
                    onPressed: () {
                      EditDialogs.showBasicInfoDialog(
                        context: context,
                        name: profile.name,
                        location: profile.location,
                        email: profile.email,
                        onSave: (name, loc, email) {
                          provider.updateProfile(
                            name: name,
                            location: loc,
                            email: email,
                            aboutMe: profile.aboutMe,
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),

            // --- ABOUT ME SECTION ---
            SectionCard(
              title: 'About me',
              icon: Icons.person_outline,
              trailing: IconButton(
                icon: const Icon(Icons.edit, color: Color(0xFFFF9228), size: 20),
                onPressed: () {
                  EditDialogs.showAboutMeDialog(
                    context: context,
                    initialText: profile.aboutMe,
                    onSave: (val) {
                      provider.updateProfile(
                        name: profile.name,
                        location: profile.location,
                        email: profile.email,
                        aboutMe: val,
                      );
                    },
                  );
                },
              ),
              child: Text(
                profile.aboutMe.isNotEmpty ? profile.aboutMe : 'No description added.',
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  height: 1.5,
                  color: const Color(0xFF130160).withOpacity(0.8),
                ),
              ),
            ),

            // --- WORK EXPERIENCE SECTION ---
            SectionCard(
              title: 'Work experience',
              icon: Icons.work_outline,
              trailing: IconButton(
                icon: const Icon(Icons.add, color: Color(0xFFFF9228), size: 20),
                onPressed: () {
                  EditDialogs.showWorkExperienceDialog(
                    context: context,
                    onSave: (role, company, duration) {
                      provider.addWorkExperience(role, company, duration);
                    },
                  );
                },
              ),
              children: provider.workExperiences.isEmpty
                  ? [
                      Text(
                        'No work experiences.',
                        style: GoogleFonts.outfit(fontSize: 14, color: Colors.grey),
                      )
                    ]
                  : provider.workExperiences.map((work) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF130160).withOpacity(0.01),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade100),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    work.role,
                                    style: GoogleFonts.outfit(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF130160),
                                    ),
                                  ),
                                  Text(
                                    work.company,
                                    style: GoogleFonts.outfit(
                                      fontSize: 13,
                                      color: const Color(0xFF130160).withOpacity(0.7),
                                    ),
                                  ),
                                  Text(
                                    work.duration,
                                    style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.edit_outlined, color: Color(0xFF130160), size: 18),
                              onPressed: () {
                                EditDialogs.showWorkExperienceDialog(
                                  context: context,
                                  initialRole: work.role,
                                  initialCompany: work.company,
                                  initialDuration: work.duration,
                                  onSave: (role, company, duration) {
                                    provider.updateWorkExperience(work.id!, role, company, duration);
                                  },
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 18),
                              onPressed: () {
                                provider.deleteWorkExperience(work.id!);
                              },
                            ),
                          ],
                        ),
                      );
                    }).toList(),
            ),

            // --- EDUCATION SECTION ---
            SectionCard(
              title: 'Education',
              icon: Icons.school_outlined,
              trailing: IconButton(
                icon: const Icon(Icons.add, color: Color(0xFFFF9228), size: 20),
                onPressed: () {
                  EditDialogs.showEducationDialog(
                    context: context,
                    onSave: (degree, school, duration) {
                      provider.addEducation(degree, school, duration);
                    },
                  );
                },
              ),
              children: provider.educations.isEmpty
                  ? [
                      Text(
                        'No education entries.',
                        style: GoogleFonts.outfit(fontSize: 14, color: Colors.grey),
                      )
                    ]
                  : provider.educations.map((edu) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF130160).withOpacity(0.01),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade100),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    edu.degree,
                                    style: GoogleFonts.outfit(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF130160),
                                    ),
                                  ),
                                  Text(
                                    edu.school,
                                    style: GoogleFonts.outfit(
                                      fontSize: 13,
                                      color: const Color(0xFF130160).withOpacity(0.7),
                                    ),
                                  ),
                                  Text(
                                    edu.duration,
                                    style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.edit_outlined, color: Color(0xFF130160), size: 18),
                              onPressed: () {
                                EditDialogs.showEducationDialog(
                                  context: context,
                                  initialDegree: edu.degree,
                                  initialSchool: edu.school,
                                  initialDuration: edu.duration,
                                  onSave: (degree, school, duration) {
                                    provider.updateEducation(edu.id!, degree, school, duration);
                                  },
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 18),
                              onPressed: () {
                                provider.deleteEducation(edu.id!);
                              },
                            ),
                          ],
                        ),
                      );
                    }).toList(),
            ),

            // --- SKILL SECTION ---
            SectionCard(
              title: 'Skill',
              icon: Icons.lightbulb_outline,
              trailing: IconButton(
                icon: const Icon(Icons.edit, color: Color(0xFFFF9228), size: 20),
                onPressed: () {
                  EditDialogs.showSkillsDialog(
                    context: context,
                    initialSkills: provider.skills.map((s) => s.name).toList(),
                    onSave: (skills) {
                      provider.updateSkills(skills);
                    },
                  );
                },
              ),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: provider.skills.map((skill) {
                  return Chip(
                    label: Text(
                      skill.name,
                      style: GoogleFonts.outfit(fontSize: 12, color: const Color(0xFF130160)),
                    ),
                    backgroundColor: const Color(0xFF130160).withOpacity(0.05),
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  );
                }).toList(),
              ),
            ),

            // --- LANGUAGE SECTION ---
            SectionCard(
              title: 'Language',
              icon: Icons.translate_outlined,
              trailing: IconButton(
                icon: const Icon(Icons.edit, color: Color(0xFFFF9228), size: 20),
                onPressed: () {
                  EditDialogs.showLanguagesDialog(
                    context: context,
                    initialLanguages: provider.languages.map((l) => l.name).toList(),
                    onSave: (langs) {
                      provider.updateLanguages(langs);
                    },
                  );
                },
              ),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: provider.languages.map((lang) {
                  return Chip(
                    label: Text(
                      lang.name,
                      style: GoogleFonts.outfit(fontSize: 12, color: const Color(0xFF130160)),
                    ),
                    backgroundColor: const Color(0xFF130160).withOpacity(0.05),
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  );
                }).toList(),
              ),
            ),

            // --- APPRECIATION SECTION ---
            SectionCard(
              title: 'Appreciation',
              icon: Icons.emoji_events_outlined,
              trailing: IconButton(
                icon: const Icon(Icons.add, color: Color(0xFFFF9228), size: 20),
                onPressed: () {
                  EditDialogs.showAppreciationDialog(
                    context: context,
                    onSave: (title, subtitle, year) {
                      provider.addAppreciation(title, subtitle, year);
                    },
                  );
                },
              ),
              children: provider.appreciations.isEmpty
                  ? [
                      Text(
                        'No appreciation items.',
                        style: GoogleFonts.outfit(fontSize: 14, color: Colors.grey),
                      )
                    ]
                  : provider.appreciations.map((app) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF130160).withOpacity(0.01),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade100),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    app.title,
                                    style: GoogleFonts.outfit(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF130160),
                                    ),
                                  ),
                                  Text(
                                    app.subtitle,
                                    style: GoogleFonts.outfit(
                                      fontSize: 13,
                                      color: const Color(0xFF130160).withOpacity(0.7),
                                    ),
                                  ),
                                  Text(
                                    app.year,
                                    style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.edit_outlined, color: Color(0xFF130160), size: 18),
                              onPressed: () {
                                EditDialogs.showAppreciationDialog(
                                  context: context,
                                  initialTitle: app.title,
                                  initialSubtitle: app.subtitle,
                                  initialYear: app.year,
                                  onSave: (title, subtitle, year) {
                                    provider.updateAppreciation(app.id!, title, subtitle, year);
                                  },
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 18),
                              onPressed: () {
                                provider.deleteAppreciation(app.id!);
                              },
                            ),
                          ],
                        ),
                      );
                    }).toList(),
            ),

            // --- BOTTOM UPDATE BUTTON ---
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Profile updated successfully in SQLite!',
                          style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.w500),
                        ),
                        backgroundColor: const Color(0xFF130160),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    );
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF130160),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                  ),
                  child: Text(
                    'UPDATE',
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
