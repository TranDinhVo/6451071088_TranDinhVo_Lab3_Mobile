import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/profile_provider.dart';
import 'widgets/profile_header.dart';
import 'widgets/section_card.dart';
import 'widgets/edit_dialogs.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _currentIndex = 4; // Highlight Profile tab by default

  @override
  void initState() {
    super.initState();
    // Load profile data on start
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProfileProvider>(context, listen: false).loadProfileData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProfileProvider>(context);

    if (provider.isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFFF5F5F7),
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFF130160)),
        ),
      );
    }

    final profile = provider.profile;
    if (profile == null) {
      return const Scaffold(
        backgroundColor: Color(0xFFF5F5F7),
        body: Center(
          child: Text('No profile found. Database failed to initialize.'),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Gorgeous Profile Header
            ProfileHeader(
              profile: profile,
              onEditPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const EditProfileScreen()),
                );
              },
            ),

            const SizedBox(height: 12),

            // --- ABOUT ME SECTION ---
            SectionCard(
              title: 'About me',
              icon: Icons.person_outline,
              trailing: _buildAddIndicator(onTap: () {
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
              }),
              child: Text(
                profile.aboutMe.isNotEmpty
                    ? profile.aboutMe
                    : 'Add something about yourself...',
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
              trailing: _buildAddIndicator(onTap: () {
                EditDialogs.showWorkExperienceDialog(
                  context: context,
                  onSave: (role, company, duration) {
                    provider.addWorkExperience(role, company, duration);
                  },
                );
              }),
              children: provider.workExperiences.isEmpty
                  ? [
                      Text(
                        'No work experience added yet.',
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          color: const Color(0xFF130160).withOpacity(0.5),
                        ),
                      )
                    ]
                  : provider.workExperiences.map((work) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFF9228).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.business,
                                color: Color(0xFFFF9228),
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    work.role,
                                    style: GoogleFonts.outfit(
                                      fontSize: 15,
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
                                  const SizedBox(height: 2),
                                  Text(
                                    work.duration,
                                    style: GoogleFonts.outfit(
                                      fontSize: 12,
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                ],
                              ),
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
              trailing: _buildAddIndicator(onTap: () {
                EditDialogs.showEducationDialog(
                  context: context,
                  onSave: (degree, school, duration) {
                    provider.addEducation(degree, school, duration);
                  },
                );
              }),
              children: provider.educations.isEmpty
                  ? [
                      Text(
                        'No education details added yet.',
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          color: const Color(0xFF130160).withOpacity(0.5),
                        ),
                      )
                    ]
                  : provider.educations.map((edu) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: const Color(0xFF130160).withOpacity(0.06),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.school,
                                color: Color(0xFF130160),
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    edu.degree,
                                    style: GoogleFonts.outfit(
                                      fontSize: 15,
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
                                  const SizedBox(height: 2),
                                  Text(
                                    edu.duration,
                                    style: GoogleFonts.outfit(
                                      fontSize: 12,
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                ],
                              ),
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
              trailing: _buildAddIndicator(onTap: () {
                EditDialogs.showSkillsDialog(
                  context: context,
                  initialSkills: provider.skills.map((s) => s.name).toList(),
                  onSave: (skills) {
                    provider.updateSkills(skills);
                  },
                );
              }),
              child: provider.skills.isEmpty
                  ? Text(
                      'No skills listed.',
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        color: const Color(0xFF130160).withOpacity(0.5),
                      ),
                    )
                  : Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: provider.skills.map((skill) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF130160).withOpacity(0.05),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            skill.name,
                            style: GoogleFonts.outfit(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF130160),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
            ),

            // --- LANGUAGE SECTION ---
            SectionCard(
              title: 'Language',
              icon: Icons.translate_outlined,
              trailing: _buildAddIndicator(onTap: () {
                EditDialogs.showLanguagesDialog(
                  context: context,
                  initialLanguages: provider.languages.map((l) => l.name).toList(),
                  onSave: (langs) {
                    provider.updateLanguages(langs);
                  },
                );
              }),
              child: provider.languages.isEmpty
                  ? Text(
                      'No languages listed.',
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        color: const Color(0xFF130160).withOpacity(0.5),
                      ),
                    )
                  : Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: provider.languages.map((lang) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF130160).withOpacity(0.05),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            lang.name,
                            style: GoogleFonts.outfit(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF130160),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
            ),

            // --- APPRECIATION SECTION ---
            SectionCard(
              title: 'Appreciation',
              icon: Icons.emoji_events_outlined,
              trailing: _buildAddIndicator(onTap: () {
                EditDialogs.showAppreciationDialog(
                  context: context,
                  onSave: (title, subtitle, year) {
                    provider.addAppreciation(title, subtitle, year);
                  },
                );
              }),
              children: provider.appreciations.isEmpty
                  ? [
                      Text(
                        'No appreciation records.',
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          color: const Color(0xFF130160).withOpacity(0.5),
                        ),
                      )
                    ]
                  : provider.appreciations.map((app) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFF9228).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.stars,
                                color: Color(0xFFFF9228),
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    app.title,
                                    style: GoogleFonts.outfit(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF130160),
                                    ),
                                  ),
                                  if (app.subtitle.isNotEmpty)
                                    Text(
                                      app.subtitle,
                                      style: GoogleFonts.outfit(
                                        fontSize: 13,
                                        color: const Color(0xFF130160).withOpacity(0.7),
                                      ),
                                    ),
                                  const SizedBox(height: 2),
                                  Text(
                                    app.year,
                                    style: GoogleFonts.outfit(
                                      fontSize: 12,
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
            ),

            // --- RESUME SECTION ---
            SectionCard(
              title: 'Resume',
              icon: Icons.description_outlined,
              trailing: _buildAddIndicator(onTap: () {
                EditDialogs.showResumeDialog(
                  context: context,
                  onSave: (fileName, fileSize) {
                    provider.addResume(fileName, fileSize);
                  },
                );
              }),
              children: provider.resumes.isEmpty
                  ? [
                      Text(
                        'No uploaded resume documents.',
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          color: const Color(0xFF130160).withOpacity(0.5),
                        ),
                      )
                    ]
                  : provider.resumes.map((res) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF130160).withOpacity(0.02),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade100),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.picture_as_pdf,
                              color: Colors.redAccent,
                              size: 32,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    res.fileName,
                                    style: GoogleFonts.outfit(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF130160),
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${res.fileSize} • ${res.dateAdded}',
                                    style: GoogleFonts.outfit(
                                      fontSize: 11,
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                              onPressed: () {
                                provider.deleteResume(res.id!);
                              },
                            ),
                          ],
                        ),
                      );
                    }).toList(),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF130160).withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, -4),
            )
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF130160),
          unselectedItemColor: Colors.grey.shade400,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          elevation: 0,
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.work_outline),
              activeIcon: Icon(Icons.work),
              label: 'Jobs',
            ),
            BottomNavigationBarItem(
              icon: Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: Color(0xFF130160),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: Colors.white),
              ),
              label: 'Add',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline),
              activeIcon: Icon(Icons.chat_bubble),
              label: 'Chat',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddIndicator({required VoidCallback onTap}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color(0xFFFF9228).withOpacity(0.15),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.add,
            size: 18,
            color: Color(0xFFFF9228),
          ),
        ),
      ),
    );
  }
}
