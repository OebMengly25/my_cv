/// All CV content in one place.
///
/// Edit this file to update the CV text without touching the layout code.
class CvData {
  const CvData._();

  static const String name = 'OEB MENGLY';
  static const String title = 'Telecommunications and Network Engineering';

  // ---- Contact ----------------------------------------------------------
  static const String phoneDisplay = '+855 97 679 2272';
  static const String phoneUri = 'tel:+855976792272';

  static const String emailDisplay = 'oebmengly66@gmail.com';
  static const String emailUri = 'mailto:oebmengly66@gmail.com';

  static const String githubDisplay = 'Oebmengly25';
  static const String githubUri = 'https://github.com/Oebmengly25';

  static const String location = 'Phnom Penh';

  // ---- Sidebar ----------------------------------------------------------
  static const List<EducationEntry> education = [
    EducationEntry(
      school: 'Institute of Technology of Cambodia',
      detail: 'Telecommunications and Network',
      date: 'Sept 2022 – Expected July 2027',
    ),
    EducationEntry(
      school: 'Australian Centre of Education',
      detail: 'GEP (General English Program) — Level 11B',
      date: 'September 2025',
    ),
    EducationEntry(
      school: 'HunSen Siemreap High School',
      detail: 'High School Diploma',
      date: 'Graduated 2022',
    ),
  ];

  static const List<String> skills = [
    'Manual and Regression Testing',
    'Test Case Creation & Bug Reporting',
    'Java',
    'C / C++',
    'Flutter & Dart',
    'Arduino IDE',
    'Git',
    'Tailscale',
    'Networking Fundamentals',
    'Microsoft Word, Excel, PowerPoint & Teams',
  ];

  static const List<LanguageEntry> languages = [
    LanguageEntry('Khmer', 'Native'),
    LanguageEntry('English', 'Intermediate'),
  ];

  // ---- Main -------------------------------------------------------------
  static const String summary =
      'Student in a 5-year Telecommunications and Network Engineering program '
      'at the Institute of Technology of Cambodia, seeking a network engineering '
      'internship. Strong foundation in networking and telecom protocols, with '
      'hands-on experience in software testing (QA) and programming in Java and '
      'Flutter. Eager to apply my skills to help build, maintain, and '
      'troubleshoot reliable network systems.';

  static const List<ExperienceEntry> experience = [
    ExperienceEntry(
      role: 'QA Intern',
      company: 'Saida Tech Digital Solution Cambodia',
      date: 'Jul 2025 – Oct 2025',
      bullets: [
        'Performed manual testing of a School Management System on web, Android, and iOS platforms',
        'Created and executed test cases, identified defects, and reported bugs to development teams',
        'Conducted functional, usability, data validation, and regression testing',
        'Tested user roles, permissions, student management, and mobile app features',
      ],
      tools: 'Tools: TestFlight, Figma, Google Sheets, Chrome DevTools',
    ),
  ];

  static const List<ProjectEntry> projects = [
    ProjectEntry(
      name: 'Bus Booking App',
      stack: 'Flutter, Dart, Firebase',
      bullets: [
        'Developed a mobile bus ticket booking app with user authentication, profile management, seat selection, and ticket booking',
        'Integrated Firebase Firestore for real-time data and designed a responsive UI following Material Design',
      ],
    ),
    ProjectEntry(
      name: 'Personal Budget Tracker',
      stack: 'Java, Scene Builder, CSV',
      bullets: [
        'Built a desktop app to track income and expenses, helping users save money and avoid debt',
      ],
    ),
    ProjectEntry(
      name: 'Smart Clothes Collection System (IoT)',
      stack: 'ESP32, Blynk',
      bullets: [
        'Detects rain with a rainfall sensor and automatically operates a servo',
        'Manual control and live status through a Blynk mobile dashboard',
      ],
    ),
    ProjectEntry(
      name: 'Network Security Lab',
      stack: 'OWASP Juice Shop, Java, OWASP',
      bullets: [
        'Set up OWASP Juice Shop, a deliberately vulnerable web app, in a Docker container',
        'Practiced finding and understanding security flaws in a safe environment',
      ],
    ),
  ];

  static const List<String> interests = [
    'Exploring AI tools and open-source projects, researching network technologies',
    'Hackathons, coding challenges, volunteering in GTR Charity Trip and IDP',
  ];

  static const ReferenceEntry reference = ReferenceEntry(
    name: 'Dr. SRENG Sokchenda',
    role: 'ITC / Head of Dept. GTR',
    phoneDisplay: '+855 12 407 910',
    phoneUri: 'tel:+85512407910',
    emailDisplay: 'sokchenda@itc.edu.kh',
    emailUri: 'mailto:sokchenda@itc.edu.kh',
  );
}

class EducationEntry {
  const EducationEntry({
    required this.school,
    required this.detail,
    required this.date,
  });

  final String school;
  final String detail;
  final String date;
}

class LanguageEntry {
  const LanguageEntry(this.name, this.level);

  final String name;
  final String level;
}

class ExperienceEntry {
  const ExperienceEntry({
    required this.role,
    required this.company,
    required this.date,
    required this.bullets,
    required this.tools,
  });

  final String role;
  final String company;
  final String date;
  final List<String> bullets;
  final String tools;
}

class ProjectEntry {
  const ProjectEntry({
    required this.name,
    required this.stack,
    required this.bullets,
  });

  final String name;
  final String stack;
  final List<String> bullets;
}

class ReferenceEntry {
  const ReferenceEntry({
    required this.name,
    required this.role,
    required this.phoneDisplay,
    required this.phoneUri,
    required this.emailDisplay,
    required this.emailUri,
  });

  final String name;
  final String role;
  final String phoneDisplay;
  final String phoneUri;
  final String emailDisplay;
  final String emailUri;
}
