import 'package:flutter/widgets.dart';
import 'package:hsdash_mobile/features/legal/legal_documents.dart';
import 'package:hsdash_mobile/features/legal/legal_screen.dart';

/// Legal and support pages. Shown in-app; the same text is published at the URLs
/// below for the App Store listing.
abstract final class AppLegal {
  static const privacyPolicyUrl = 'https://hswf.app/privacy';
  static const termsOfUseUrl = 'https://hswf.app/terms';
  static const supportEmail = legalContactEmail;
  static const supportUrl = 'https://hswf.app/support';

  static Future<void> openPrivacyPolicy(BuildContext context) =>
      LegalScreen.open(context, privacyPolicyDocument);

  static Future<void> openTermsOfUse(BuildContext context) =>
      LegalScreen.open(context, termsOfUseDocument);

  static Future<void> openSupport(BuildContext context) =>
      LegalScreen.open(context, supportDocument);
}
