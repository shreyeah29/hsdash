# App Store Connect listing — HSWF

Use these values when submitting **HSWF** for App Store review.

## App identity

| Field | Value |
|-------|--------|
| Name | HSWF |
| Subtitle | Wedding production workspace |
| Bundle ID | `com.hsdash.hsdashMobile` |
| SKU | `hswf-ios` (any unique SKU is fine) |
| Primary category | Business |
| Secondary category | Productivity (optional) |
| Version | Match `pubspec.yaml` (currently **1.0.2**) |

## URLs

| Field | Value |
|-------|--------|
| Privacy Policy URL | https://hswf.app/privacy |
| Support URL | https://hswf.app/support |
| Marketing URL (optional) | https://hswf.app |
| Copyright | © Harishankar Photography |

## Promotional text (optional, updatable anytime)

```
HSWF keeps wedding shoots, deliverables, and the studio team in one place — calendar, tasks, leads, and careers.
```

## Description

```
HSWF is Harishankar Photography’s wedding production workspace for studio staff.

Admins plan shoots, manage leads and quotations, track deliverables, browse the wedding archive, and review career applications.

Coordinators and editors see today’s work, update task status, and stay aligned with the studio calendar.

Sign-in is for authorized HSWF team members only. Public Join Us and enquiry forms are available on the web for applicants and clients.
```

## Keywords (100 characters max, comma-separated)

```
wedding,photography,production,studio,calendar,deliverables,tasks,team,HSWF
```

## What’s New (1.0.2)

```
• Privacy Policy, Terms of Use and Help & Support now open inside the app
• Delete your account from the account menu
• Branded launch screen
• Careers Join Us link in the inbox
```

## Age rating

Complete Apple’s questionnaire. Suggested answers for this internal ops app:

- No unrestricted web browsing
- No gambling / contests
- No mature / sexual content
- No frequent realistic violence
- Medical / alcohol / etc.: None

Likely result: **4+**

## App Privacy (nutrition labels)

Must match `ios/Runner/PrivacyInfo.xcprivacy`. In App Store Connect → App Privacy:

- **Do you or your third-party partners collect data from this app?** Yes
- **Tracking:** No (no ads, no third-party analytics SDKs)

Data types — for each: *Linked to the user* = Yes, *Used for tracking* = No, *Purpose* = **App Functionality** only:

| Category | Data type | Why |
|---|---|---|
| Contact Info | Name | Team member's account name; client/couple names on shoots and leads |
| Contact Info | Email Address | Optional account email; lead contact details |
| Contact Info | Phone Number | Lead and client contact details |
| User Content | Other User Content | Shoot notes, task updates, quotations, lead notes |
| Identifiers | User ID | Account ID used to sign in and assign work |

Do not add Diagnostics, Location, Photos, Contacts or Usage Data — the app does not collect them.

## Review notes (App Review Information)

Sign-in required: **Yes**. Provide a dedicated reviewer login — a separate ADMIN account, never the
studio owner's account (reviewers may test Delete account on it). Type the password into App Store
Connect yourself.

```
Username: <reviewer account>
Password: <temporary password>
```

Notes for reviewers:

```
HSWF is the wedding production workspace for Harishankar Photography's studio team (admins, coordinators and editors). Accounts are issued by a studio admin; there is no public sign-up and no in-app purchase.

Please sign in with the demo admin account above to see the shoot calendar, deadlines, leads, quotations, team and careers inbox.

Privacy Policy, Terms of Use and Help & Support: on the login screen (links at the bottom) and in the account menu (tap the profile picture at the top of Home).

Account deletion: account menu → Delete account → enter the password → confirm. The account is deleted and signed out immediately.

The app does not use the camera, microphone, photos, contacts or location, and contains no ads or tracking.

Web: https://hswf.app · Privacy: https://hswf.app/privacy · Terms: https://hswf.app/terms · Support: https://hswf.app/support
```

Contact email: hello@hswf.in

If App Review says the app is only for one company's staff (Guideline 3.2), request **Unlisted App
Distribution** (https://developer.apple.com/support/unlisted-app-distribution/) and resubmit; the app
stays on the App Store but is only reachable by its direct link.

## Screenshots (you must capture these)

Required for iPhone (at least one size set):

1. Login / brand screen
2. Admin home / calendar
3. Shoot detail or deadlines
4. Team / Careers inbox
5. Editor or coordinator work view (optional but strong)

Use a 6.9" iPhone (for example iPhone 17 Pro Max simulator, 1320 × 2868) for the required set. The app is iPhone-only from build 5, so iPad screenshots are not needed.

## Upload build

IPA path after local build:

`mobile/build/ios/ipa/hsdash_mobile.ipa`

Upload with **Transporter** or Xcode Organizer → Distribute App, or from the terminal:
`xcodebuild -exportArchive -archivePath build/ios/archive/Runner.xcarchive -exportOptionsPlist <plist with destination=upload, method=app-store-connect> -allowProvisioningUpdates`

Current upload: **1.0.2 (5)**.
