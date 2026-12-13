import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'cv_data.dart';

// ---- Palette --------------------------------------------------------------
const Color kSidebarBg = Color(0xFF26333F);
const Color kSidebarText = Color(0xFFE8EDF2);
const Color kSidebarMuted = Color(0xFF9FB0C0);
const Color kHeading = Color(0xFF2B2B2B);
const Color kBody = Color(0xFF3A3A3A);
const Color kMuted = Color(0xFF777777);
const Color kAccent = Color(0xFF3E92C2);
const Color kPageBg = Color(0xFFF3F4F6);

class CvPage extends StatelessWidget {
  const CvPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPageBg,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 960;

          if (isWide) {
            // Two-column "document" layout, like the PDF.
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: const [
                    SizedBox(width: 320, child: _Sidebar()),
                    Expanded(child: _MainContent()),
                  ],
                ),
              ),
            );
          }

          // Stacked layout for phones / narrow windows.
          return SingleChildScrollView(
            child: Column(
              children: const [
                _Sidebar(),
                _MainContent(),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Opens tel:, mailto: and https:// links in the matching system app.
Future<void> openLink(String url) async {
  final uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

// =============================================================================
// Sidebar
// =============================================================================
class _Sidebar extends StatelessWidget {
  const _Sidebar();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: kSidebarBg,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _ProfilePhoto(),
              const SizedBox(height: 20),
              _sectionTitle('CONTACT'),
              _contactTile(
                icon: Icons.phone_rounded,
                label: 'Phone',
                value: CvData.phoneDisplay,
                url: CvData.phoneUri,
              ),
              _contactTile(
                icon: Icons.email_rounded,
                label: 'Email',
                value: CvData.emailDisplay,
                url: CvData.emailUri,
              ),
              _contactTile(
                icon: Icons.code_rounded,
                label: 'Github',
                value: CvData.githubDisplay,
                url: CvData.githubUri,
              ),
              _contactTile(
                icon: Icons.location_on_rounded,
                label: 'Location',
                value: CvData.location,
              ),
              const SizedBox(height: 22),
              _sectionTitle('EDUCATION'),
              for (final item in CvData.education) _EducationTile(item: item),
              const SizedBox(height: 22),
              _sectionTitle('SKILLS'),
              for (final skill in CvData.skills)
                _bullet(skill, dark: true, compact: true),
              const SizedBox(height: 22),
              _sectionTitle('LANGUAGE'),
              for (final lang in CvData.languages)
                _bullet('${lang.name} (${lang.level})',
                    dark: true, compact: true),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: const TextStyle(
          color: kSidebarText,
          fontSize: 13,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.6,
        ),
      ),
    );
  }

  Widget _contactTile({
    required IconData icon,
    required String label,
    required String value,
    String? url,
  }) {
    final content = Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 15, color: kAccent),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 13.5,
                  height: 1.35,
                  color: kSidebarText,
                ),
                children: [
                  TextSpan(
                    text: '$label: ',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: kSidebarMuted,
                    ),
                  ),
                  TextSpan(
                    text: value,
                    style: url != null
                        ? const TextStyle(
                            color: kAccent,
                            decoration: TextDecoration.underline,
                            decorationColor: kAccent,
                          )
                        : const TextStyle(color: kSidebarText),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    if (url == null) return content;

    return InkWell(
      onTap: () => openLink(url),
      borderRadius: BorderRadius.circular(6),
      child: content,
    );
  }
}

class _ProfilePhoto extends StatelessWidget {
  const _ProfilePhoto();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 176,
        height: 176,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: kAccent, width: 3),
        ),
        clipBehavior: Clip.antiAlias,
        child: Image.asset(
          'assets/images/mengly_photo.jpg',
          fit: BoxFit.cover,
          // Shows a placeholder until the photo asset is added.
          errorBuilder: (_, __, ___) => Container(
            color: const Color(0xFF33465A),
            child: const Icon(Icons.person_rounded,
                size: 72, color: kSidebarMuted),
          ),
        ),
      ),
    );
  }
}

class _EducationTile extends StatelessWidget {
  const _EducationTile({required this.item});

  final EducationEntry item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.school,
            style: const TextStyle(
              color: kSidebarText,
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            item.detail,
            style: const TextStyle(
              color: kSidebarMuted,
              fontSize: 13,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            item.date,
            style: const TextStyle(
              color: kSidebarMuted,
              fontSize: 12.5,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// Main content
// =============================================================================
class _MainContent extends StatelessWidget {
  const _MainContent();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 34),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _Header(),
                _section('SUMMARY'),
                Text(
                  CvData.summary,
                  style: _bodyStyle(),
                ),
                _section('WORK EXPERIENCE'),
                for (final job in CvData.experience) _ExperienceTile(job),
                _section('PROJECTS'),
                for (final project in CvData.projects)
                  _ProjectTile(project),
                _section('INTERESTS'),
                for (final interest in CvData.interests)
                  _bullet(interest),
                _section('REFERENCES'),
                const _ReferenceTile(),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static TextStyle _bodyStyle() => const TextStyle(
        color: kBody,
        fontSize: 14,
        height: 1.5,
      );

  Widget _section(String title) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 26, bottom: 12),
      padding: const EdgeInsets.only(bottom: 5),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFBFC5CB), width: 1.4),
        ),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: kHeading,
          fontSize: 14.5,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.1,
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.sizeOf(context).width < 960;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isNarrow) ...[
          const _ProfilePhoto(),
          const SizedBox(height: 18),
        ],
        Text(
          CvData.name,
          style: const TextStyle(
            color: kHeading,
            fontSize: 38,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.5,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          CvData.title,
          style: const TextStyle(
            color: kMuted,
            fontSize: 15.5,
            fontStyle: FontStyle.italic,
          ),
        ),
        const SizedBox(height: 14),
        Container(
          height: 2,
          width: double.infinity,
          color: kSidebarBg,
        ),
      ],
    );
  }
}

class _ExperienceTile extends StatelessWidget {
  const _ExperienceTile(this.job);

  final ExperienceEntry job;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              style: _MainContent._bodyStyle(),
              children: [
                TextSpan(
                  text: '${job.role} ',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
                TextSpan(
                  text: '| ${job.company}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: kBody,
                  ),
                ),
              ],
            ),
          ),
          Text(
            job.date,
            style: const TextStyle(
              color: kMuted,
              fontSize: 13,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 8),
          for (final bullet in job.bullets) _bullet(bullet),
          const SizedBox(height: 6),
          Text(
            job.tools,
            style: const TextStyle(
              color: kMuted,
              fontSize: 13,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProjectTile extends StatelessWidget {
  const _ProjectTile(this.project);

  final ProjectEntry project;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              style: _MainContent._bodyStyle(),
              children: [
                TextSpan(
                  text: '${project.name} ',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
                TextSpan(
                  text: '| ${project.stack}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: kBody,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          for (final bullet in project.bullets) _bullet(bullet),
        ],
      ),
    );
  }
}

class _ReferenceTile extends StatelessWidget {
  const _ReferenceTile();

  @override
  Widget build(BuildContext context) {
    final ref = CvData.reference;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ref.name,
          style: const TextStyle(
            color: kHeading,
            fontSize: 14.5,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          ref.role,
          style: const TextStyle(color: kBody, fontSize: 14, height: 1.4),
        ),
        const SizedBox(height: 6),
        _contactLink(
          icon: Icons.phone_rounded,
          label: 'Phone',
          value: ref.phoneDisplay,
          url: ref.phoneUri,
        ),
        _contactLink(
          icon: Icons.email_rounded,
          label: 'Email',
          value: ref.emailDisplay,
          url: ref.emailUri,
        ),
      ],
    );
  }

  Widget _contactLink({
    required IconData icon,
    required String label,
    required String value,
    required String url,
  }) {
    return InkWell(
      onTap: () => openLink(url),
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            Icon(icon, size: 15, color: kAccent),
            const SizedBox(width: 8),
            Text(
              '$label: ',
              style: const TextStyle(
                color: kMuted,
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            Flexible(
              child: Text(
                value,
                style: const TextStyle(
                  color: kAccent,
                  fontSize: 13.5,
                  decoration: TextDecoration.underline,
                  decorationColor: kAccent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// Shared bits
// =============================================================================
Widget _bullet(String text, {bool dark = false, bool compact = false}) {
  return Padding(
    padding: EdgeInsets.only(bottom: compact ? 7 : 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Container(
            width: 4,
            height: 4,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: dark ? kAccent : kHeading,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: dark ? kSidebarText : kBody,
              fontSize: compact ? 13 : 14,
              height: 1.45,
            ),
          ),
        ),
      ],
    ),
  );
}
