import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EditDialogs {
  // Common Text Field decoration
  static InputDecoration _inputDecoration(String labelText, IconData icon) {
    return InputDecoration(
      labelText: labelText,
      labelStyle: GoogleFonts.outfit(color: const Color(0xFF130160).withOpacity(0.6)),
      prefixIcon: Icon(icon, color: const Color(0xFF130160)),
      filled: true,
      fillColor: const Color(0xFF130160).withOpacity(0.03),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF130160), width: 1.5),
      ),
    );
  }

  // --- SHOW DIALOG HELPER ---
  static void _showCustomDialog({
    required BuildContext context,
    required String title,
    required Widget content,
    required VoidCallback onSave,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 10,
          backgroundColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.outfit(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF130160),
                  ),
                ),
                const SizedBox(height: 16),
                content,
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: onSave,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF130160),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'SAVE',
                          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF130160),
                          side: const BorderSide(color: Color(0xFFE5E5E5)),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'CLOSE',
                          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // --- ABOUT ME DIALOG ---
  static void showAboutMeDialog({
    required BuildContext context,
    required String initialText,
    required Function(String) onSave,
  }) {
    final controller = TextEditingController(text: initialText);
    _showCustomDialog(
      context: context,
      title: 'About me',
      content: TextField(
        controller: controller,
        maxLines: 5,
        style: GoogleFonts.outfit(),
        decoration: InputDecoration(
          hintText: 'Tell me about you...',
          hintStyle: GoogleFonts.outfit(color: Colors.grey.shade400),
          filled: true,
          fillColor: const Color(0xFF130160).withOpacity(0.02),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF130160), width: 1.5),
          ),
        ),
      ),
      onSave: () {
        onSave(controller.text.trim());
        Navigator.pop(context);
      },
    );
  }

  // --- WORK EXPERIENCE DIALOG ---
  static void showWorkExperienceDialog({
    required BuildContext context,
    String? initialRole,
    String? initialCompany,
    String? initialDuration,
    required Function(String role, String company, String duration) onSave,
  }) {
    final roleController = TextEditingController(text: initialRole);
    final companyController = TextEditingController(text: initialCompany);
    final durationController = TextEditingController(text: initialDuration);

    _showCustomDialog(
      context: context,
      title: initialRole == null ? 'Add Work Experience' : 'Edit Work Experience',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: roleController,
            style: GoogleFonts.outfit(),
            decoration: _inputDecoration('Role Title', Icons.work_outline),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: companyController,
            style: GoogleFonts.outfit(),
            decoration: _inputDecoration('Company Name', Icons.business_outlined),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: durationController,
            style: GoogleFonts.outfit(),
            decoration: _inputDecoration('Duration (e.g. 2018 - 2022)', Icons.date_range_outlined),
          ),
        ],
      ),
      onSave: () {
        if (roleController.text.isNotEmpty && companyController.text.isNotEmpty) {
          onSave(
            roleController.text.trim(),
            companyController.text.trim(),
            durationController.text.trim(),
          );
          Navigator.pop(context);
        }
      },
    );
  }

  // --- EDUCATION DIALOG ---
  static void showEducationDialog({
    required BuildContext context,
    String? initialDegree,
    String? initialSchool,
    String? initialDuration,
    required Function(String degree, String school, String duration) onSave,
  }) {
    final degreeController = TextEditingController(text: initialDegree);
    final schoolController = TextEditingController(text: initialSchool);
    final durationController = TextEditingController(text: initialDuration);

    _showCustomDialog(
      context: context,
      title: initialDegree == null ? 'Add Education' : 'Edit Education',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: degreeController,
            style: GoogleFonts.outfit(),
            decoration: _inputDecoration('Degree / Field', Icons.school_outlined),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: schoolController,
            style: GoogleFonts.outfit(),
            decoration: _inputDecoration('School / University', Icons.account_balance_outlined),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: durationController,
            style: GoogleFonts.outfit(),
            decoration: _inputDecoration('Duration', Icons.date_range_outlined),
          ),
        ],
      ),
      onSave: () {
        if (degreeController.text.isNotEmpty && schoolController.text.isNotEmpty) {
          onSave(
            degreeController.text.trim(),
            schoolController.text.trim(),
            durationController.text.trim(),
          );
          Navigator.pop(context);
        }
      },
    );
  }

  // --- APPRECIATION DIALOG ---
  static void showAppreciationDialog({
    required BuildContext context,
    String? initialTitle,
    String? initialSubtitle,
    String? initialYear,
    required Function(String title, String subtitle, String year) onSave,
  }) {
    final titleController = TextEditingController(text: initialTitle);
    final subtitleController = TextEditingController(text: initialSubtitle);
    final yearController = TextEditingController(text: initialYear);

    _showCustomDialog(
      context: context,
      title: initialTitle == null ? 'Add Appreciation' : 'Edit Appreciation',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: titleController,
            style: GoogleFonts.outfit(),
            decoration: _inputDecoration('Award / Recognition', Icons.emoji_events_outlined),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: subtitleController,
            style: GoogleFonts.outfit(),
            decoration: _inputDecoration('Category / Organization', Icons.category_outlined),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: yearController,
            style: GoogleFonts.outfit(),
            decoration: _inputDecoration('Year Received', Icons.calendar_today_outlined),
          ),
        ],
      ),
      onSave: () {
        if (titleController.text.isNotEmpty) {
          onSave(
            titleController.text.trim(),
            subtitleController.text.trim(),
            yearController.text.trim(),
          );
          Navigator.pop(context);
        }
      },
    );
  }

  // --- SKILLS MULTI-SELECT DIALOG ---
  static void showSkillsDialog({
    required BuildContext context,
    required List<String> initialSkills,
    required Function(List<String>) onSave,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        List<String> tempSkills = List.from(initialSkills);
        final addController = TextEditingController();

        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              backgroundColor: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Add Skill',
                      style: GoogleFonts.outfit(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF130160),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: addController,
                            style: GoogleFonts.outfit(),
                            decoration: InputDecoration(
                              hintText: 'Enter a skill...',
                              hintStyle: GoogleFonts.outfit(color: Colors.grey.shade400),
                              filled: true,
                              fillColor: const Color(0xFF130160).withOpacity(0.03),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            onSubmitted: (val) {
                              if (val.trim().isNotEmpty) {
                                setState(() {
                                  tempSkills.add(val.trim());
                                  addController.clear();
                                });
                              }
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(Icons.add_circle, color: Color(0xFF130160), size: 36),
                          onPressed: () {
                            if (addController.text.trim().isNotEmpty) {
                              setState(() {
                                tempSkills.add(addController.text.trim());
                                addController.clear();
                              });
                            }
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 180),
                      child: SingleChildScrollView(
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: tempSkills.map((skill) {
                            return Chip(
                              label: Text(
                                skill,
                                style: GoogleFonts.outfit(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                              backgroundColor: const Color(0xFF130160),
                              deleteIcon: const Icon(Icons.close, size: 14, color: Colors.white),
                              onDeleted: () {
                                setState(() {
                                  tempSkills.remove(skill);
                                });
                              },
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              elevation: 0,
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              onSave(tempSkills);
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF130160),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              'SAVE',
                              style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFF130160),
                              side: const BorderSide(color: Color(0xFFE5E5E5)),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              'CLOSE',
                              style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // --- LANGUAGES DIALOG ---
  static void showLanguagesDialog({
    required BuildContext context,
    required List<String> initialLanguages,
    required Function(List<String>) onSave,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        List<String> tempLangs = List.from(initialLanguages);
        final addController = TextEditingController();

        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              backgroundColor: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Edit Languages',
                      style: GoogleFonts.outfit(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF130160),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: addController,
                            style: GoogleFonts.outfit(),
                            decoration: InputDecoration(
                              hintText: 'Enter language...',
                              hintStyle: GoogleFonts.outfit(color: Colors.grey.shade400),
                              filled: true,
                              fillColor: const Color(0xFF130160).withOpacity(0.03),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            onSubmitted: (val) {
                              if (val.trim().isNotEmpty) {
                                setState(() {
                                  tempLangs.add(val.trim());
                                  addController.clear();
                                });
                              }
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(Icons.add_circle, color: Color(0xFF130160), size: 36),
                          onPressed: () {
                            if (addController.text.trim().isNotEmpty) {
                              setState(() {
                                tempLangs.add(addController.text.trim());
                                addController.clear();
                              });
                            }
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 180),
                      child: SingleChildScrollView(
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: tempLangs.map((lang) {
                            return Chip(
                              label: Text(
                                lang,
                                style: GoogleFonts.outfit(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                              backgroundColor: const Color(0xFF130160),
                              deleteIcon: const Icon(Icons.close, size: 14, color: Colors.white),
                              onDeleted: () {
                                setState(() {
                                  tempLangs.remove(lang);
                                });
                              },
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              elevation: 0,
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              onSave(tempLangs);
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF130160),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              'SAVE',
                              style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFF130160),
                              side: const BorderSide(color: Color(0xFFE5E5E5)),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              'CLOSE',
                              style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // --- ADD RESUME DIALOG ---
  static void showResumeDialog({
    required BuildContext context,
    required Function(String fileName, String fileSize) onSave,
  }) {
    final nameController = TextEditingController();
    final sizeController = TextEditingController(text: '800 Kb');

    _showCustomDialog(
      context: context,
      title: 'Add Resume Document',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: nameController,
            style: GoogleFonts.outfit(),
            decoration: _inputDecoration('Document Name (e.g. My-CV-2026)', Icons.picture_as_pdf_outlined),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: sizeController,
            style: GoogleFonts.outfit(),
            decoration: _inputDecoration('File Size (e.g. 1.2 Mb)', Icons.sd_card_outlined),
          ),
        ],
      ),
      onSave: () {
        if (nameController.text.isNotEmpty) {
          onSave(
            nameController.text.trim(),
            sizeController.text.trim(),
          );
          Navigator.pop(context);
        }
      },
    );
  }

  // --- BASIC INFO DIALOG (Name, Location, Email) ---
  static void showBasicInfoDialog({
    required BuildContext context,
    required String name,
    required String location,
    required String email,
    required Function(String name, String location, String email) onSave,
  }) {
    final nameController = TextEditingController(text: name);
    final locationController = TextEditingController(text: location);
    final emailController = TextEditingController(text: email);

    _showCustomDialog(
      context: context,
      title: 'Basic Information',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: nameController,
            style: GoogleFonts.outfit(),
            decoration: _inputDecoration('Full Name', Icons.person_outline),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: emailController,
            style: GoogleFonts.outfit(),
            decoration: _inputDecoration('Email / Username', Icons.alternate_email_outlined),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: locationController,
            style: GoogleFonts.outfit(),
            decoration: _inputDecoration('Location', Icons.location_on_outlined),
          ),
        ],
      ),
      onSave: () {
        if (nameController.text.isNotEmpty) {
          onSave(
            nameController.text.trim(),
            locationController.text.trim(),
            emailController.text.trim(),
          );
          Navigator.pop(context);
        }
      },
    );
  }
}
