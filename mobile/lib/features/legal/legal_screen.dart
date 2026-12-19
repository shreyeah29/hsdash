import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hsdash_mobile/config/theme.dart';
import 'package:hsdash_mobile/features/legal/legal_documents.dart';
import 'package:url_launcher/url_launcher.dart';

/// Shows a [LegalDocument] (privacy policy, terms, support) as a native in-app page.
class LegalScreen extends StatelessWidget {
  const LegalScreen({super.key, required this.document});

  final LegalDocument document;

  static Future<void> open(BuildContext context, LegalDocument document) {
    return Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute<void>(builder: (_) => LegalScreen(document: document)),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Always light, so the text stays readable whichever workspace theme opened it.
    return Theme(
      data: buildAppTheme(),
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.dark,
        child: Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            title: Text(document.title),
            backgroundColor: AppColors.background,
            foregroundColor: AppColors.textPrimary,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
          ),
          body: SafeArea(
            top: false,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
              children: [
                Text(
                  document.subtitle,
                  style: const TextStyle(color: AppColors.textMuted, fontSize: 14, height: 1.4),
                ),
                const SizedBox(height: 8),
                for (final section in document.sections) _SectionView(section: section),
                const SizedBox(height: 24),
                const _ContactButton(),
                if (document.showLastUpdated) ...[
                  const SizedBox(height: 20),
                  const Text(
                    'Last updated: $legalLastUpdated',
                    style: TextStyle(color: AppColors.textMuted, fontSize: 12),
                  ),
                ],
                const SizedBox(height: 8),
                Text(
                  '© ${DateTime.now().year} Harishankar Photography · HSWF',
                  style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionView extends StatelessWidget {
  const _SectionView({required this.section});

  final LegalSection section;

  @override
  Widget build(BuildContext context) {
    const body = TextStyle(color: AppColors.textPrimary, fontSize: 15, height: 1.5);
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (section.heading != null) ...[
            Text(
              section.heading!,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
          ],
          for (final bullet in section.bullets)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('•  ', style: body),
                  Expanded(child: Text(bullet, style: body)),
                ],
              ),
            ),
          for (final paragraph in section.paragraphs)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(paragraph, style: body),
            ),
        ],
      ),
    );
  }
}

class _ContactButton extends StatelessWidget {
  const _ContactButton();

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () async {
        final uri = Uri(scheme: 'mailto', path: legalContactEmail, query: 'subject=HSWF app');
        final opened = await launchUrl(uri).catchError((_) => false);
        if (!opened && context.mounted) {
          await Clipboard.setData(const ClipboardData(text: legalContactEmail));
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Email address copied: $legalContactEmail')),
            );
          }
        }
      },
      icon: const Icon(Icons.mail_outline_rounded),
      label: const Text('Email $legalContactEmail'),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.violet,
        minimumSize: const Size.fromHeight(48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
