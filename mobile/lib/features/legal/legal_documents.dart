/// Full text of HSWF's legal and support pages, shown inside the app.
///
/// Keep this in step with `frontend/src/pages/LegalPages.tsx` (hswf.app/privacy,
/// /terms, /support) so the App Store listing URLs and the in-app text match.
library;

const legalContactEmail = 'hello@hswf.in';
const legalLastUpdated = '19 December 2026';

class LegalSection {
  const LegalSection({this.heading, this.paragraphs = const [], this.bullets = const []});

  final String? heading;
  final List<String> paragraphs;
  final List<String> bullets;
}

class LegalDocument {
  const LegalDocument({
    required this.title,
    required this.subtitle,
    required this.sections,
    this.showLastUpdated = true,
  });

  final String title;
  final String subtitle;
  final List<LegalSection> sections;
  final bool showLastUpdated;
}

const privacyPolicyDocument = LegalDocument(
  title: 'Privacy Policy',
  subtitle: 'How HSWF handles information in the web app and mobile app.',
  sections: [
    LegalSection(paragraphs: [
      'Harishankar Photography ("HSWF", "we", "us") operates the HSWF wedding production '
          'dashboard at hswf.app and the HSWF mobile application. This policy explains what '
          'information we process when you use those products.',
    ]),
    LegalSection(heading: 'Who this applies to', paragraphs: [
      'HSWF is a studio operations tool for our team (admins, coordinators, and editors) and '
          'related workflows such as public enquiry and quotation links. It is not a consumer '
          'social network. Accounts are created for team members by a studio administrator.',
    ]),
    LegalSection(heading: 'Information we process', bullets: [
      'Account information — your name, username, password (stored only as a secure hash), '
          'role, team, and an optional email address.',
      'Production data — shoot calendar entries, client and couple names, contact details, '
          'event details, venues, team assignments, deliverable tasks, leads, quotations, and '
          'career applications, as entered by our staff or submitted through public forms.',
      'Work activity — task updates, shift start and end times, and notifications generated '
          'while you use the app.',
      'Information needed to run the service — sign-in tokens and standard server logs (for '
          'example IP address, timestamps, and error diagnostics) used for security and reliability.',
    ], paragraphs: [
      'The mobile app does not request access to your camera, microphone, photos, contacts, '
          'or location, and it does not collect data for advertising.',
    ]),
    LegalSection(heading: 'How we use information', bullets: [
      'To sign you in and operate wedding production workflows',
      'To respond to enquiries and manage quotations',
      'To review career applications',
      'To keep the service secure and troubleshoot issues',
    ], paragraphs: [
      'We do not sell personal information. We do not track you across other companies\' apps '
          'or websites, and the app contains no advertising or third-party analytics.',
    ]),
    LegalSection(heading: 'Where information is stored', paragraphs: [
      'Your sign-in token is kept in the device\'s secure storage (the iOS Keychain). All other '
          'data is stored on our servers and sent over encrypted connections (HTTPS).',
    ]),
    LegalSection(heading: 'Sharing', paragraphs: [
      'We use infrastructure providers to host the application and database. Those providers '
          'process data only to provide their services to us. We may disclose information if '
          'required by law. We do not share personal information with anyone else.',
    ]),
    LegalSection(heading: 'Retention', paragraphs: [
      'Production and account data are kept for as long as needed to run studio operations, '
          'unless deleted earlier at a client\'s or team member\'s request.',
    ]),
    LegalSection(heading: 'Deleting your account', paragraphs: [
      'You can delete your HSWF account at any time from inside the app: open the account menu '
          'and choose "Delete account". This permanently removes your name, username, email, '
          'password, and notifications, and signs you out on every device. Studio work records '
          'you contributed to (such as tasks and quotations) stay with the studio but are no longer '
          'linked to you by name. This cannot be undone.',
      'You can also ask us to delete your account or any other information by emailing '
          '$legalContactEmail.',
    ]),
    LegalSection(heading: 'Security', paragraphs: [
      'We use industry-standard protections such as encrypted connections, hashed passwords, '
          'and access controls. No method of transmission or storage is 100% secure.',
    ]),
    LegalSection(heading: 'Children', paragraphs: [
      'HSWF is not directed at children under 13, and we do not knowingly collect data from them.',
    ]),
    LegalSection(heading: 'Your choices', paragraphs: [
      'You can update your username and password in the app, and delete your account as described '
          'above. People who submitted an enquiry or career application can contact us to correct '
          'or delete that submission.',
    ]),
    LegalSection(heading: 'Changes to this policy', paragraphs: [
      'We may update this policy. The date below changes when we do.',
    ]),
    LegalSection(heading: 'Contact', paragraphs: [
      'Questions about this policy: $legalContactEmail',
    ]),
  ],
);

const termsOfUseDocument = LegalDocument(
  title: 'Terms of Use',
  subtitle: 'Rules for using the HSWF web and mobile products.',
  sections: [
    LegalSection(paragraphs: [
      'By accessing HSWF (web or mobile), you agree to these terms. If you do not agree, do not '
          'use the service.',
    ]),
    LegalSection(heading: 'The service', paragraphs: [
      'HSWF is a wedding production operations tool provided by Harishankar Photography for '
          'authorized studio staff and related public forms (enquiry, quotations, careers). '
          'Features may change as we improve the product. The app is free to use and has no '
          'in-app purchases.',
    ]),
    LegalSection(heading: 'Accounts', paragraphs: [
      'Accounts are issued by a studio administrator. You must keep your login credentials '
          'confidential and use only the access we grant you. You are responsible for activity '
          'under your account. Tell us promptly if you suspect unauthorized use. You can delete '
          'your account at any time from the account menu in the app.',
    ]),
    LegalSection(heading: 'Acceptable use', bullets: [
      'Use HSWF only for legitimate studio work and authorized submissions',
      'Do not attempt to access other users\' data without permission',
      'Do not disrupt, reverse engineer, or abuse the service',
      'Do not upload unlawful, abusive, or harmful content',
    ]),
    LegalSection(heading: 'Client and production data', paragraphs: [
      'Staff must handle client and wedding data carefully and only as needed for production '
          'work. Public form submitters confirm the information they provide is accurate to the '
          'best of their knowledge.',
    ]),
    LegalSection(heading: 'Intellectual property', paragraphs: [
      'The HSWF software, branding, and related materials belong to Harishankar Photography or '
          'its licensors. You receive a limited, non-transferable right to use the service — not '
          'ownership of the software.',
    ]),
    LegalSection(heading: 'Apple App Store terms', paragraphs: [
      'If you downloaded the app from the Apple App Store, your use is also subject to Apple\'s '
          'Licensed Application End User License Agreement. These terms are between you and '
          'Harishankar Photography, not Apple. Apple is not responsible for the app, its content, '
          'maintenance, or support, or for any claims relating to it.',
    ]),
    LegalSection(heading: 'Termination', paragraphs: [
      'We may suspend or remove access for anyone who breaks these terms or leaves the studio '
          'team. You may stop using the service and delete your account at any time.',
    ]),
    LegalSection(heading: 'Disclaimer', paragraphs: [
      'The service is provided "as is" without warranties of uninterrupted availability. To the '
          'fullest extent permitted by law, we are not liable for indirect or consequential '
          'damages arising from use of HSWF.',
    ]),
    LegalSection(heading: 'Changes', paragraphs: [
      'We may update these terms. Continued use after changes means you accept the updated '
          'terms. The date below changes when we do.',
    ]),
    LegalSection(heading: 'Contact', paragraphs: [
      'Questions: $legalContactEmail',
    ]),
  ],
);

const supportDocument = LegalDocument(
  title: 'Help & Support',
  subtitle: 'Help for the HSWF web dashboard and mobile app.',
  showLastUpdated: false,
  sections: [
    LegalSection(paragraphs: [
      'HSWF is Harishankar Photography\'s wedding production workspace for studio staff.',
    ]),
    LegalSection(heading: 'Contact us', paragraphs: [
      'Email: $legalContactEmail',
      'We usually reply within 1–2 business days.',
    ]),
    LegalSection(heading: 'Common requests', bullets: [
      'Sign-in or password help for team accounts',
      'Access for a new team member',
      'Deleting your account (you can also do this yourself from the account menu)',
      'Questions about the Careers / Join Us form',
      'App install or update issues',
    ]),
    LegalSection(heading: 'On the web', paragraphs: [
      'The same information is available at hswf.app/support, hswf.app/privacy and hswf.app/terms.',
    ]),
  ],
);
