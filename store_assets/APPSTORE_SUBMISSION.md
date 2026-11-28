# LeoCore ERP — App Store Submission Pack

Bundle ID: `sek.leocore.erp` · Team: `QH862RRRJ6` · Latest shipped: `2.13.0` build `16`
In flight: `2.13.3` build `19` (iOS skips 2.13.1 and 2.13.2 — Android shipped vc17, vc18)
Target: iPhone only · Min iOS 15.0

---

## 1. App Information

| Field | Value |
|---|---|
| App Name (≤30) | `LeoCore ERP` |
| Subtitle (≤30) | `Inventory, Sales & Reports` |
| Primary Category | Business |
| Secondary Category | Productivity |
| Age Rating | 4+ |
| Price | Free |
| Primary Language | English (U.S.) |
| Also localized | Arabic (RTL supported in-app) |

## 2. URLs

| Field | Value |
|---|---|
| Privacy Policy URL | `https://seksolution.com/leocore-erp-mobile-privacy.html` |
| Support URL | `https://leocoreerp.seksolution.com` |
| Marketing URL | `https://leocoreerp.seksolution.com` |

> **The Privacy Policy URL is on the apex domain, not the `leocoreerp.` subdomain.**
> `leocoreerp.seksolution.com/leocore-erp-mobile-privacy.html` does **not** serve the
> policy — it 301s to `seksolution.com/leocoreerp.html`, the product marketing page.
> Pointing the privacy field there is the same class of error as the 3.2 rejection.
> Verified 2026-09-24: the apex URL returns 200 and the title
> "Privacy Policy — LeoCore ERP Mobile". The Support and Marketing URLs on the
> subdomain are correct — they redirect to the product page, which is what those
> two fields want.
>
> **Never point any of these at `souqekamil.com`.** That domain is parked and
> serves the hosting provider's placeholder page; a reviewer who followed the
> Support URL there is what triggered the 3.2 rejection on 2026-09-04. All three
> now point at the real product site. Always use **https://**.

## 3. Keywords (≤100 chars, no spaces after commas)

```
erp,inventory,barcode,stock,invoice,pos,sales,quotation,supplier,warehouse,scanner,business,bahrain
```

## 4. Promotional Text (≤170)

> Promotional text is **blank on every new version** and must be re-entered.
> Current: **`promo_text_2.13.0.txt`** (162/170 chars). Shown below is the 2.6.0 text.

```
Run your business from your pocket — scan barcodes, raise invoices and quotations,
count stock, and see live sales, margin and aging reports.
```

## 5. Description

```
LeoCore ERP Mobile is the companion app for LeoCore ERP. Sign in to your company's
LeoCore server and manage inventory, sales and customers from anywhere — with the
same data, roles and permissions you already use on the desktop.

SCAN AND SELL
• Scan product barcodes with the camera to pull items up instantly
• Raise a cash sales invoice by scanning straight into the cart
• Create quotations and send them as a PDF
• Print barcode and shelf labels directly from your phone

INVENTORY IN YOUR HAND
• Full product catalogue with search, photos and live stock levels
• Stock counts with expected vs. counted quantities and variance
• Low stock and dead stock alerts so nothing goes unnoticed

CUSTOMERS AND SUPPLIERS
• Customer directory with a 360° view of activity
• Record receipts against outstanding invoices
• Account statements for both customers and suppliers

REPORTS THAT MATTER
• Sales and purchase reports with top-selling lists
• Business health: receivables aging, cash position, margin and trends
• Figures update live from your LeoCore server

BUILT FOR WORK
• English and Arabic, with full right-to-left layout
• Face ID / Touch ID unlock keeps business data private
• Light and dark themes
• Role-based access — users only see the modules they are entitled to

REQUIREMENTS
LeoCore ERP Mobile requires an active LeoCore ERP server and a user account issued
by your company's administrator. It is not a standalone product.
```

## 6. What's New in This Version

> Current iOS release notes: **`whats_new_ios_2.13.0.txt`**.
>
> **Murtuza now writes the `whats_new_ios_*.txt` files himself** (from 2.12.0), and
> they are good — he corrects the Android-only bullets, and the 2.13.0 file already
> folds in the 2.12.0 highlights for the skip. Review them rather than rewrite them,
> but still check each claim against iOS behaviour.
>
> **Keep an iOS-only copy of every release note.** `whats_new_<ver>.txt` is Murtuza's
> Android text and routinely contains bullets iOS never gets, so it cannot be used
> verbatim. Dropped so far:
>
> - 2.9.0 "no PDF app" prompt — iOS always opens PDFs via Quick Look, so it never fires.
> - 2.10.0 "Statements and PDFs save to Downloads … Share sends the saved file" — the
>   Downloads write, the MediaStore call and the "Saved to Downloads" toast all sit
>   behind `Platform.isAndroid`. On iOS `_savePdf` writes to the app's Documents
>   directory and `_deliverPdf` opens it with `OpenFilex` exactly as in 2.9.0, so iOS
>   gained nothing. Verified against the diff, not the commit message.
> - 2.10.0 "Fixed sharing, PDF opening and barcode scanning on some phones" — that is
>   the CameraX unpin (see the log for 2026-10-27); iOS registers plugins via pods and
>   was never affected.
> - 2.13.0 "Document scan keeps the paper colour ... a yellow slip stays yellow" —
>   softened for iOS to the cleanup and the three tone modes. On Android the native
>   scanner runs in base mode so no filter touches the colours before
>   `enhanceScans`; iOS uses VisionKit via `cunning_document_scanner`, which applies
>   its own processing and offers no way to disable it, so what reaches the Dart
>   cleanup may already be normalised toward white. The modes and the shadow/text
>   cleanup do work on iOS. Restore the stronger wording once someone scans a
>   coloured slip on an iPhone and confirms the tone survives.
> - 2.11.0 "Product photos: thumbnails and a full-screen viewer with share and
>   download" — **iOS has had the thumbnails and the viewer since 2.9.0.** 2.11.0 only
>   extracted the inline `_FullScreenGallery` into the shared `photo_viewer.dart` and
>   added share + save buttons, so the iOS bullet claims only those. Re-announcing a
>   shipped feature as new is the same trap as the Android-only bullets; check the
>   diff, not the headline.
>
> iOS also skipped 2.8.0 entirely, so `whats_new_ios_2.9.0.txt` is the 2.8.0 and 2.9.0
> bullets merged and neither Android file is complete on its own.
>
> **Send the notes unwrapped.** The `.txt` files are hard-wrapped for editing, and
> 2.9.0 was pushed to App Store Connect with those wraps still in, which double-wraps
> on a narrow phone. Join each bullet onto one line before the PATCH.
>
> Shown below is the 2.6.0 text.

```
• Manager Reports — receivables aging, cash position, margin and trend analysis
• Print Labels — generate barcode and shelf labels from your phone
• Login now remembers the servers you use and offers them in a dropdown
• Clearer message when an administrator disables mobile access
• Stability and performance improvements
```

## 7. App Review Information  ← MOST IMPORTANT SECTION

The app is behind a login wall. **Apple will reject it without working credentials.**

| Field | Value |
|---|---|
| Sign-in required | YES |
| Demo Server URL | `https://leocoredemo.seksolution.com` (pre-filled by the app) |
| Username | `mic` |
| Password | `mic@159357` |

**Notes for Reviewer** — the live text is **`apple_review_notes.txt`**, which is
what was actually submitted for 2.7.0. The block below is the shorter 2.6.0
draft, kept for reference:

```
LeoCore ERP Mobile is a B2B companion app for LeoCore ERP, an on-premise/hosted
business management system used by retail and wholesale companies. It is not a
standalone app — it requires a LeoCore ERP server.

HOW TO SIGN IN
1. Launch the app. The first screen asks for a "Server location".
2. It is already pre-filled with https://leocoredemo.seksolution.com
3. Username: mic    Password: mic@159357
4. Tap Sign in. The demo account has all modules enabled.

ACCOUNTS
User accounts are provisioned by the customer's own ERP administrator inside the
LeoCore ERP back office. The app cannot register accounts and does not offer
account creation, so guideline 5.1.1(v) account deletion does not apply — an
administrator removes users from the server.

CAMERA
The camera is used only to scan product barcodes and to attach a product photo.
On the Simulator the scanner cannot open a camera; please test on a device.

FACE ID
Face ID is an optional convenience lock for re-entry and can be disabled in Settings.
```

## 8. Privacy — Nutrition Labels

No analytics, advertising or tracking SDKs are present (verified against pubspec).
Tokens and settings live only in the iOS Keychain on-device.

**App Privacy answers:**

- *Do you or your third-party partners collect data from this app?* → **Yes**
  (business data is sent to the customer's own LeoCore server)
- *Used for tracking?* → **No, across the board**

| Data Type | Collected | Linked to user | Tracking | Purpose |
|---|---|---|---|---|
| Contact Info — Name | Yes | Yes | No | App Functionality |
| Identifiers — User ID | Yes | Yes | No | App Functionality |
| Other Data (business/inventory records) | Yes | Yes | No | App Functionality |
| Photos | Yes | Yes | No | App Functionality |
| Usage Data / Diagnostics | No | — | — | — |
| Location | No | — | — | — |

## 9. Screenshots — REQUIRED

Only one size is mandatory:

- **6.9" iPhone — 1290 × 2796 px** (portrait), 3 to 10 images, no alpha channel.

The existing `screenshot_*.png` files are **1080 × 1920 (Android)** and will be
rejected. They must be replaced.

Captured and ready in `store_assets/ios_screenshots_6.9/` (1320×2868, no alpha):
1. `01_dashboard.png`      — dashboard: AR 809,629 BHD, low-stock, workspace grid
2. `02_products.png`       — product catalogue with category filters and prices
3. `03_product_detail.png` — barcode, VAT class, cost price, Add-to-memo / Count
4. `04_customers.png`      — customer directory with balances and ageing badges
5. `05_customer_360.png`   — outstanding balance, ageing bars, call/WhatsApp/navigate
6. `06_print_labels.png`   — Print Labels with template selected, 22 labels queued
7. `07_attach_docs.png`    — Attach Docs (2.7.0): DEMO-INV-00142 matched as a
   Sales Invoice, Invoice 00142.pdf queued, all four input methods visible

NOT used: Reports and Manager Reports (Business health) render empty because the
demo dataset has no recent sales. See section 9b for demo-account module access.

## 9b. Demo-account module access (verified 2026-08-18)

The app hides modules the server does not grant. `AppState` derives each gate
from `/api/mobile/v1/menu`, so what a reviewer sees depends entirely on the
`mic` account's permissions. Measured against the live demo server:

| Gate | Demo user `mic` |
|---|---|
| Suppliers, Reports, Business health, Stock count, Cash sale | VISIBLE |
| Print Labels (`mLabels`) | VISIBLE — granted 2026-08-18 |

Print Labels was originally permission-gated off for `mic` — `/label-templates`
returned 403 and the menu omitted it, so the row did not render in More at all.
That was correct app behaviour, not a bug: calling `openLabels()` directly (as a
screenshot harness can) bypasses the gate and surfaces a toast a real user would
never see. Both the permission and a template have since been added.

RESOLVED 2026-08-18: `mic` was granted the **Barcode Labels** permission and a
template was created (`id 1, "Barcode", 50x30mm`). Verified end to end —
`/label-templates` returns the template, and `POST /labels/print` returns a
valid `application/pdf` (22 KB, 2 pages). Screenshot 06 shows it working.

Re-verify any time with:

```
TOK=$(curl -sS -X POST https://leocoredemo.seksolution.com/api/mobile/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"mic","password":"mic@159357","deviceName":"diag"}' \
  | python3 -c "import sys,json;print(json.load(sys.stdin)['accessToken'])")

curl -sS -H "Authorization: Bearer $TOK" \
  https://leocoredemo.seksolution.com/api/mobile/v1/label-templates
```
Expect HTTP 200 and a template list, and a label entry in `/menu`.

**Reports / Business health render empty**: the demo company has no sales in the
last 7/30 days, so those screens show zeros and "No activity in this period".
Not a rejection risk, but seeding recent demo sales would make review — and any
sales demo — look considerably better.

## 10. Export Compliance

Already answered in `Info.plist` via `ITSAppUsesNonExemptEncryption = false`
(standard HTTPS only). App Store Connect will not prompt on upload.

---

## Pre-flight checklist

- [x] Bundle ID `sek.leocore.erp`, team set
- [x] Privacy usage strings for camera, photo library, Face ID
- [x] Export compliance declared
- [x] App icon 1024×1024, no alpha
- [x] Launch image replaced (was a 1×1 placeholder)
- [x] Target narrowed to iPhone only
- [x] Release archive builds clean (180 MB — was 202 MB before the ML Kit removal)
- [x] `mobile_scanner` 5.2.3 → 7.4.0 (iOS backend swapped from Google ML Kit to Apple Vision)
- [x] Login footer version un-hardcoded (showed a stale v2.4.1, now reads the bundle)
- [x] **Apple Distribution certificate** — created (Souq E Kamil Trading and Solutions WLL, QH862RRRJ6)
- [x] **App Store provisioning profile** — 'iOS Team Store Provisioning Profile: sek.leocore.erp'
- [x] **Signed App Store IPA built** — `store_assets/LeoCoreERP-2.6.0-b7-appstore.ipa` (21 MB)
- [x] **App record created in App Store Connect**
- [x] **Build 7 uploaded** — 2026-08-18, delivery UUID e2ddd1dd-1752-457c-aa9e-fb8a7441b741
- [x] **6.9" screenshots** — 5 captured from the live demo server at 1320×2868, alpha stripped, in `store_assets/ios_screenshots_6.9/`
- [x] **Demo account for review** — mic / mic@159357

---

# Appendix A — Signing setup (do this in Xcode, once)

You currently have only an **Apple Development** certificate. Uploading needs an
**Apple Distribution** certificate plus an **App Store** provisioning profile.
Xcode creates both automatically once the account is connected.

### A1. Confirm the account is in Xcode
1. Open **Xcode → Settings → Accounts**
2. Confirm `info@seksolution.com` is listed. If not, click **+ → Apple ID** and sign in.
3. Select the account. In the right pane confirm the team whose ID is **QH862RRRJ6**.
4. Your role must be **Account Holder** or **Admin** — a Developer-role user
   cannot create distribution certificates.

### A2. Let Xcode create the distribution certificate
```
open /Users/hussaindeen/Documents/LeoCoreMobile/leocore_mobile/ios/Runner.xcworkspace
```
1. Select the **Runner** target → **Signing & Capabilities** tab
2. Tick **Automatically manage signing**
3. Set **Team** to the QH862RRRJ6 team
4. Switch the tab's config selector to **Release**
5. Xcode provisions the certificate + profile and the yellow warning clears

Verify from the terminal — you should now see an "Apple Distribution" line:
```
security find-identity -v -p codesigning
```

### A3. Create the app record in App Store Connect
1. Go to https://appstoreconnect.apple.com → **My Apps → +  → New App**
2. Platform **iOS**, Name **LeoCore ERP**, Primary Language **English (U.S.)**
3. Bundle ID: pick **sek.leocore.erp**
   - If it is not in the list, register it first at
     https://developer.apple.com/account/resources/identifiers
4. SKU: `LEOCORE-ERP-IOS` (any internal string)
5. User Access: Full Access

### A4. Build and upload  (VERIFIED WORKING 2026-08-18)

Auth uses an App Store Connect API key, **not** an app-specific password.
`altool --store-password-in-keychain-item` is BROKEN in Xcode 26 — it writes the
item with a NULL service attribute and then cannot read its own item back. Do not
use it. The API key path below works.

Credentials already installed:
```
Key file    ~/.appstoreconnect/private_keys/AuthKey_R86H46956N.p8   (chmod 600)
Key ID      R86H46956N
Issuer ID   afc4f68b-4d8f-4940-ad87-fbd53041cc13
```

Full release sequence:
```
cd /Users/hussaindeen/Documents/LeoCoreMobile/leocore_mobile
# bump `version:` in pubspec.yaml first — build number must increase every upload

flutter build ipa --release --export-method app-store

xcrun altool --validate-app -f build/ios/ipa/*.ipa -t ios \
  --apiKey R86H46956N --apiIssuer afc4f68b-4d8f-4940-ad87-fbd53041cc13

xcrun altool --upload-app -f build/ios/ipa/*.ipa -t ios \
  --apiKey R86H46956N --apiIssuer afc4f68b-4d8f-4940-ad87-fbd53041cc13
```

### A4b. The build number in the IPA is NOT the one in pubspec.yaml

Flutter generates `ExportOptions.plist` with `manageAppVersionAndBuildNumber = true`.
On export, Xcode queries App Store Connect, finds the highest build already
uploaded, and stamps the IPA with **max(`pubspec.yaml` build, highest-on-ASC + 1)**.
So it will never duplicate a build number, but it *does* honour `pubspec.yaml` when
that is already higher. Verified 2026-08-19:

| Artifact | CFBundleVersion |
|---|---|
| `pubspec.yaml` | 8 |
| `Runner.xcarchive` | 8 |
| `build/ios/iphoneos/Runner.app` (device build) | 8 |
| **exported `LeoCore ERP.ipa`** | **9** (8 was the highest on ASC) |

Consequences:

- You cannot accidentally upload a duplicate build number. Convenient.
- Confirmed again 2026-09-24 for 2.9.0: `pubspec.yaml` said 11 and the highest on
  ASC was 9, so +1 would have given 10 — the exported IPA was stamped **11**, i.e.
  the pubspec value won. iOS build 11 therefore lines up with Android vc11.
- The number shown in App Store Connect may not match `pubspec.yaml`. Read the
  IPA, not the pubspec, when you need to know what you actually shipped:
  ```
  unzip -p "build/ios/ipa/LeoCore ERP.ipa" "Payload/Runner.app/Info.plist" \
    | plutil -p - | grep CFBundleVersion
  ```
- Still bump `pubspec.yaml` for each release — it drives
  `CFBundleShortVersionString` (the user-visible version) and the Android
  `versionCode`, neither of which is auto-managed.

### A5. After upload
- The build takes 10–30 minutes to finish processing before it can be selected.
- Attach it to the version, fill in the metadata from sections 1–8 above,
  add the demo credentials in section 7, then **Add for Review**.

---

# Review status log

**2026-08-18** — build 8 uploaded, version submitted, status `WAITING_FOR_REVIEW`.

**2026-08-19** — **Rejected**, Guideline 2.1 *Information Needed — New App
Submission* (shown as `2.1.0 Performance: App Completeness`).

Not a defect. Apple's standard first-submission questionnaire: they want seven
questions answered in App Review Information → Notes, plus a screen recording
captured on a physical device. Re-verified the same day that the demo login and
both URLs still respond, so the credentials were never the problem.

The paste-ready reply, the recording shot list and the Notes-field text are in
**`APPLE_2.1_REPLY.md`**. No new build was required — build 8 stood throughout.

**2026-09-01** — replied with a 1:53 screen recording captured on a physical
iPhone 16 Pro Max (iOS 26.5.2), showing a cold launch, the full sign-in, the
camera permission alert at 00:46, a live barcode scan, populated reports, label
printing to PDF, Arabic RTL and dark theme. Sent text: `apple_reply_4000.txt`
(the reply box caps at 4000 characters, so the long form in `APPLE_2.1_REPLY.md`
does not fit). App Review Information → Notes: `apple_review_notes.txt`.
Resubmitted, `WAITING_FOR_REVIEW`.

**2026-09-04** — **Rejected again**, Guideline 3.2 *Business* — Apple judged the
app to be built for a specific organisation rather than a public audience, and
suggested Custom App or Unlisted distribution instead.

Root cause was our own listing. The **Support URL pointed at
`leocoreerp.souqekamil.com`, an unconfigured parked domain** serving the hosting
provider's placeholder page. A reviewer checking whether LeoCore ERP is a real,
openly available product found a domain-reseller ad. The description's
REQUIREMENTS paragraph ("an account issued by your company's administrator...
not a standalone product") and the phrasing of our own 2.1 reply ("the audience
is those companies' own staff, not the general public") reinforced it.

Fixes applied, in this order — the URL first, so the reply's claim was already
true when Apple checked it:

1. Support URL and Marketing URL → `https://leocoreerp.seksolution.com`, the
   real product site, which carries a "Book a 30-min walkthrough" CTA.
2. Description REQUIREMENTS rewritten — `apple_description_requirements.txt`.
3. Replied with `apple_reply_3.2.txt`, answering Apple's five questions: five
   separate unaffiliated customer companies, open to any business that buys a
   licence, accounts issued by each customer's own administrator for security
   (not as a restriction on who may become a customer), no in-app purchases,
   and the same app already publicly listed on Google Play.

**2026-09-05** — **APPROVED and live.** `READY_FOR_SALE` /
`READY_FOR_DISTRIBUTION`, submission `COMPLETE`.

---

**2026-09-11** — 2.7.0 prepared. Three changes, only one of them code:

1. **Privacy Policy URL** moved off the parked `souqekamil.com` domain to
   `https://leocoreerp.seksolution.com/leocore-erp-mobile-privacy.html`. This is
   *not* editable on a live version. App Store Connect shows the field under App
   Information and appears to accept a change, but the save is refused while
   every `appInfo` is `READY_FOR_DISTRIBUTION` — the API confirms it where the
   UI only hints. Changing it requires a new version, so budget a release for it.
2. Camera and photo-library purpose strings widened in `Info.plist`. The old
   strings said barcodes only; 2.7.0 ships Attach Docs, which scans documents.
3. Seventh screenshot added (`07_attach_docs.png`), and the review notes
   extended with `DEMO-INV-00051` / `DEMO-INV-00142` so a reviewer can actually
   exercise Attach Docs. Any other number correctly reports "not found" — with
   no real number in the notes a reviewer would have concluded the feature was
   broken. This is the same trap that produced a false "Print Labels is broken"
   finding during the 2.6.0 work: a feature that needs seeded data looks like a
   defect unless the notes hand over the data.

Note that **promotional text does not carry across versions** — it is blank on
each new version and has to be re-entered (`promo_text_2.7.0.txt`).

**2026-09-12** — build 9 uploaded and submitted, `WAITING_FOR_REVIEW`, with
**phased release** enabled (*Release update over 7-day period*).

**2026-09-13** — **APPROVED.** `READY_FOR_SALE`, build 9 `VALID`, phased release
`ACTIVE`, day 1 of 7, started 19:20 UTC. No questions this cycle: the 2.1 and
3.2 answers written for 2.6.0 carried over unchallenged.

**2026-09-20** — 2.7.0 phased release `COMPLETE`, day 7. At 100% of users.

**2026-09-24** — 2.9.0 build 11 uploaded and submitted, `WAITING_FOR_REVIEW`
(submission `44264fa4`, 11:14 UTC). **iOS skipped 2.8.0** — Android shipped
2.8.0/vc10 and 2.9.0/vc11 while iOS was still on 2.7.0/9 — so the release notes
are the 2.8.0 and 2.9.0 bullets merged, minus the "no PDF app" line, which
describes an Android-only prompt (iOS opens PDFs via Quick Look).

Nothing in the 7 commits touched `ios/` or `android/`, and no dependency
changed: it is all shared Dart, so iOS inherited every feature on merge. Checks
before upload — `flutter analyze` clean; `Info.plist` camera/photo strings
already covered the new capture-pages flow from the 2.7.0 widening; the single
`Platform.isIOS` branch (PDF-viewer store link) correctly targets
`apps.apple.com`; `in_app_update` (Play-only) stays try/caught, so it no-ops.

Verified on the Simulator against the demo server before submitting: the new
authenticated image loader, the products list (stock badge, full name, list
price, thumbnail) and the fullscreen pinch-to-zoom viewer all work on iOS.

Also this cycle: the recorded Privacy Policy URL was corrected (§2 — the
`leocoreerp.` subdomain path 301s to the marketing page), promotional text and
reviewer notes re-entered, phased release re-enabled, and the products
screenshot reshot after adding catalogue images to four demo products so the
thumbnail feature is actually visible.

**2026-09-24** — **APPROVED the same day.** Submitted 11:14 UTC, released
19:33 UTC — about eight hours, the fastest turnaround of any cycle so far.
`READY_FOR_SALE`, build 11 `VALID`, submission `44264fa4` `COMPLETE`, phased
release day 1 of 7. No questions again: the trimmed reviewer notes (4816 ->
3992 chars to fit the 4000 cap) held up, including the "Match by name" warning
that arbitrary filenames correctly report "not found".

**2026-09-30** — 2.9.0 phased release `COMPLETE`, day 7. At 100% of users.

**2026-10-20** — upstream checked: `origin/main` still at `8069288`
(2026-09-15), no new commits, branches or tags. Both platforms are on
2.9.0 / 11 and in sync for the first time since Android shipped 2.8.0.

**2026-10-27** — 2.10.0 build 12 uploaded and submitted, `WAITING_FOR_REVIEW`
(submission `4dea4458`, 19:55 UTC). Android shipped 2.10.0/vc12 on 2026-10-25
and iOS followed two days later, so there is no version gap this time.

Unlike 2.9.0, this release **does** touch native code — and still needed no iOS
work, for reasons worth recording because the commit messages do not say so:

- `MainActivity.kt` gained a `leocore/downloads` MethodChannel (MediaStore
  save / open / share, ~115 lines). There is no iOS counterpart and none is
  needed: both call sites in `app_state.dart` sit behind `Platform.isAndroid`,
  and on iOS `_savePdf` writes to the app's Documents directory and
  `_deliverPdf` opens it with `OpenFilex` exactly as in 2.9.0. No
  `MissingPluginException` path exists.
- `build.gradle.kts` unpinned CameraX. Pinning 1.4.2 against mobile_scanner 7.x
  threw `NoSuchFieldError` while attaching, which aborted plugin registration
  and left `open_filex`, `share_plus` and `package_info_plus` missing on some
  Android phones. **iOS was never affected** — pods register independently of
  gradle — so the Android "fixed sharing, PDF opening and barcode scanning"
  bullet does not belong in an iOS release note.

No dependency changed: `pubspec.lock` was untouched and only the version line
moved. `flutter analyze` clean. The IPA stamped build 12 from pubspec `2.10.0+12`
with 11 the highest on ASC, as A4b predicts.

Checked before submitting: the privacy URL on **both** `appInfo` records (live
and editable) still holds the apex `seksolution.com` URL, so the 2.9.0
correction persisted; all 7 screenshots carried over 1320x2868 and `COMPLETE`;
review details carried over intact at 3992/4000 with demo `mic`; export
compliance is declared in the Info.plist (`ITSAppUsesNonExemptEncryption=false`)
so App Store Connect never asks.

No screenshot was reshot: all three new features live in Cash Sale and
Quotation, and no screenshot in the set shows either screen.

Build 12 finished processing in **four minutes**, not the 10-30 in A5.

**2026-10-27** — **APPROVED in about three and a half hours.** Submitted 19:55
UTC, released 23:20 UTC — faster still than 2.9.0's eight hours, and the fastest
of any cycle. `READY_FOR_SALE`, build 12 `VALID`, submission `4dea4458`
`COMPLETE`, phased release `ACTIVE` day 1 of 7. No reviewer questions for the
third cycle running.

Review turnaround so far: 2.7.0 one day, 2.9.0 ~8 hours, 2.10.0 ~3.5 hours. The
reviewer notes have now carried unchanged across three submissions, so leaving
an approved 3992/4000-char block alone is worth more than squeezing in new
feature guidance — add a note only when a feature needs seeded data to look like
it works (the Attach Docs lesson from 2.7.0).

**2026-11-02** — 2.10.0 phased release `COMPLETE`, day 7. At 100% of users.
Confirmed 2026-11-10.

**2026-11-10** — 2.11.0 build 13 uploaded and submitted, `WAITING_FOR_REVIEW`
(submission `71e46fb3`, 01:38 UTC). Android shipped 2.11.0/vc13 on 2026-11-09.

**The first LeoCore release that needed real iOS work**, and not in the place it
looked. `MainActivity.kt` gained `saveToPictures` (writes to `Pictures/LeoCore`),
which looks like something to port and is not: all five `leocore/downloads` calls
are safe on iOS — three sit in explicit `Platform.isAndroid` blocks,
`saveAttachment` returns early to the share sheet, and `_sharePdf` is gated
*indirectly* by the null URI `_savePdf` always returns on iOS. Audit every call
site, not just the ones with an obvious platform check.

The gap was one missing Info.plist key. On iOS `savePicture` falls back to the
share sheet, where **Save Image** is `UIActivityTypeSaveToCameraRoll` — an
in-process write to the photo library — and the app declared only
`NSPhotoLibraryUsageDescription`. Apple documents
**`NSPhotoLibraryAddUsageDescription`** as the key required for add-only access,
so it was added and confirmed in the shipped IPA (read the IPA, not the source).
Not reproduced as a crash on a device: the key went in because shipping without
it relies on undocumented fallback, for the cost of one line.

Two consequences:

- The review notes said the photo library was requested "only" when you pick an
  image to attach. That stopped being true, so the PERMISSIONS line now discloses
  the save. Paid for by dropping Match-by-name guidance that is two releases old
  — 3992 -> 3991 of 4000.
- **Review notes do not carry over when you change them.** They carried untouched
  across 2.9.0/2.10.0, which can mislead: edit `apple_review_notes.txt` and you
  must `PATCH /v1/appStoreReviewDetails/{id}` yourself.

Checked for empty-screen traps (the Print Labels lesson, 2.7.0): the demo server
has **50 saved quotations**, and `DEMO-INV-00051` / `DEMO-INV-00142` already carry
1 and 6 attachments, so both new screens show real content and no new reviewer
guidance was needed. That API login signs the app out — one session per user.

`flutter analyze` clean, no dependency change (`pubspec.lock` untouched), and the
IPA stamped build 13 from pubspec `2.11.0+13`.

**2026-11-10** — 2.11.0 **APPROVED** in about 16 hours (submitted 01:38 UTC,
released 17:19 UTC). `READY_FOR_SALE`, phased release `ACTIVE`. No questions on
the new photo-library disclosure.

**2026-11-11** — 2.13.0 build 16 uploaded and submitted, `WAITING_FOR_REVIEW`
(submission `5e1c0a87`, 20:45 UTC). **iOS skips 2.12.0** — Android shipped
2.12.0/vc15 and 2.13.0/vc16 a day apart. Submitting ends 2.11.0's ramp at day 3
(~5% of auto-update users), a deliberate trade: 2.13.0 carries a session fix
worth more than the remaining five days of a rollout that had been clean for
two days.

Heaviest native batch so far and still nothing to port:

- A new `leocore/scanner` channel runs Google's ML Kit document scanner, with an
  ML Kit dependency added to `build.gradle.kts`. `_scanPages()` calls it only
  under `Platform.isAndroid` and falls back to `CunningDocumentScanner` on iOS —
  and on `PlatformException` / `MissingPluginException` too.
- "Check for updates" (More) is the feature that is easy to get wrong: Play's
  in-app update on Android, and on iOS an iTunes lookup that opens the returned
  `trackViewUrl` — Apple's own URL, so the never-`souqekamil.com` rule holds.
  The Play-only `_openStorePage()` is unreachable from the iOS branch.
- One new dependency, `image: ^4.2.0` (pure Dart), for the scan cleanup.

**RBAC — the real risk, and why it was safe.** 2.12.0 made every page and button
follow the role's Mobile App rights. Read naively, `rights()` returns
`Rights.none` while permissions are unknown and `home_screen.dart` only renders
the grid when `permsReady`, which would mean a blank app. It does not happen:
`MobilePermissions.fromMenu` falls back to mapping the **v1** menu shape when the
server sends no `permissions` key, so `known` still becomes true.

That fallback is the live path, not a corner case — **the demo server is still on
menu v1** (`/menu` returns `{"version":1,"items":[...]}`). Verified against it:
all 12 items `mic` receives map through with `view`, `stockAlerts` is derived
from `stockLedger` and `quotations` from `cashSales`, and **Business Health
survives because it is gated on `mAnalytics => mReports`**, not on the unmapped
`MobileFinanceReports`. Every feature in section 9b still reaches the reviewer,
so the Print Labels and Attach Docs screenshots remain honest.

Not smoke-tested on the Simulator this cycle: the RBAC conclusion is from code
plus live server data, and the mitigation is that the same shared Dart has been
live on Play since 2026-11-10.

**2026-11-12** — 2.13.0 **APPROVED** in about 18 hours (submitted 2026-11-11
20:45 UTC, released 14:50 UTC). `READY_FOR_SALE`, build 16 `VALID`, submission
`5e1c0a87` `COMPLETE`, phased release `ACTIVE` day 1 of 7, 100% on 2026-11-18.
No reviewer questions — four cycles running.

The RBAC conclusion held: the release shipped without the blank-home failure
that the naive reading of `rights()` predicts. It was still reasoned, not
observed; a Simulator sign-in remains the way to actually test that path.

2.11.0's phased release went `COMPLETE` at `currentDayNumber: 2`, superseded the
moment 2.13.0 released — as expected. **Releasing a new version ends the previous
version's ramp**, so treat an active phased release as a cost of shipping again
early, not a blocker.

Review turnaround to date: 2.7.0 one day, 2.9.0 ~8h, 2.10.0 ~3.5h, 2.11.0 ~16h,
2.13.0 ~18h.

**2026-11-18** — **China mainland removed from availability.** App Store Connect
now requires, for China mainland distribution, an AIGC services declaration and
proof of a completed Security Assessment, both by **2027-01-31**. Both run
through Chinese regulators and in practice need a Chinese entity and an ICP
filing. LeoCore is a B2B companion that is useless without a LeoCore ERP server
at the customer's own company, so the proportionate answer was to stop
distributing there rather than file. `CHN` is now `available: false`
(`PROCESSING_TO_NOT_AVAILABLE`); 147 of 175 territories remain, and the diff
confirmed 174 of 175 unchanged.

The other banner, **Retention Messaging, never applies** — the app has zero
in-app purchases and zero subscription groups.

### Changing territory availability over the API

The obvious routes both fail, so go straight to the third:

```
PATCH /v2/appAvailabilities/{appId}    403 — UPDATE not allowed
POST  /v2/appAvailabilities            409 — one already exists for this app
PATCH /v1/territoryAvailabilities/{id} 200 — this is the one
     {"data":{"type":"territoryAvailabilities","id":"<id>",
              "attributes":{"available":false}}}
```

Get `{id}` from
`GET /v2/appAvailabilities/{appId}/territoryAvailabilities?limit=200&include=territory`
— **`include=territory` is required**, or the rows come back with no territory
relationship and you cannot tell which is which. The id is base64 of
`{"s":"<appId>","t":"<CHN>"}`, but read it from the response rather than
constructing it.

**Also worth a decision:** the app is excluded from **27 territories, exactly the
EU** (presumably the DSA trader requirements), yet
`availableInNewTerritories` is **true**, so it auto-joins any territory Apple
adds. Those settings pull against each other. Left as-is — it was not part of
what was asked.

**2026-11-28** — 2.13.3 build 19 uploaded and submitted, `WAITING_FOR_REVIEW`
(submission `f6f3d70c`, 18:26 UTC). **iOS skips 2.13.1 and 2.13.2.** Three
things in this cycle are worth carrying forward.

### 1. A real bug, found only by rotating the phone

2.13.1 added the `scan_edit_screen.dart` "Adjust pages" editor. In landscape its
fixed rows — thumbnails 72, filters 48, fixes 44, three sliders, the Apply-to
row — exceed a phone's height, so the `Expanded` preview collapsed to nothing
and the stack overflowed by exactly **70px** on an iPhone 17 Pro, pushing
"Create PDF" off the bottom. Release builds hide the stripes and still clip.

Fixed in `e39dc9f`: `initState` pins `portraitUp`, `dispose` hands orientation
back with an empty list. This implements the intent already in
`AndroidManifest.xml` ("the document scanner screens are portrait-only"), which
a `uses-feature` tag declares but **does not enforce** — so Android vc19 has the
same break and the same fix.

**`lib/main_screenshot.dart` is what made this findable.** Murtuza added it in
2.13.3: a debug-only entry that drives real screens with demo data and no
sign-in, so no Simulator UI automation and no single-session logout.

```
flutter run -t lib/main_screenshot.dart --dart-define=SHOT=scan_edit
```

SHOT: count | count_search | count_counted | products | products_search |
product | scan_edit. To probe an orientation, add a temporary
`SystemChrome.setPreferredOrientations` in that file and revert it after — it
never ships, since release builds `lib/main.dart`.

### 2. `docs/MOBILE_API.md` dates every server feature — use it

Added by Murtuza (1.6.52, synced to 1.6.64). Its §12 "What changed" table maps
features to LeoCore versions, which turns "is the demo server new enough?" into
a lookup. Probing live markers against it pinned the server exactly:

| Marker | Needs | Meaning |
|---|---|---|
| `thumbUrl`, `hasMore` | 1.6.52 | present |
| `GET /menu` version 2 | 1.6.53 | absent -> server was **1.6.52** |
| `uom`, `supplierCode` | 1.6.64 | absent |
| `GET /inventory/stock-counts` | 1.6.64 | **404** |

That 404 was a **submission blocker**, not a cosmetic gap:
`count_screen.dart` loads the sheet list in a post-frame callback the moment
Stock Count opens, and on failure replaces the whole screen with an error and a
Retry that cannot succeed. A whole menu item, listed in these review notes,
would have been a dead page — for the reviewer *and* for any customer on a
pre-1.6.64 server. Submission was held until the demo server was upgraded.

**Before shipping a release that targets a new LeoCore version, probe the demo
server for that version's markers.** Being two API releases behind is normal.

### 3. Upgrading the server changed which RBAC path review exercises

The upgrade crossed 1.6.53, so `/menu` is now **v2** and the reviewer hits the
**real** permissions path — not the v1 fallback that 2.13.0 shipped against and
that the 2026-11-11 entry verified. Re-checked: `mic` returns **16 features**,
which diff **exactly 16-for-16** against the app's own `Feat` keys, so nothing
hides. Business Health is now granted directly via `MobileFinanceReports`
instead of riding on `mAnalytics`.

Still demo-data gaps, neither of which errors: `supplierCode` is absent from
`/products` (so supplier-code search cannot be shown — item code and barcode
work), and `/documents/lookup` returns `canDelete: false`, hiding the
delete-attachment button. Granting `mic` that right is the same kind of fix as
the Barcode Labels grant in section 9b.

Not done this cycle: no signed-in Simulator run against the v2 server. The
16-for-16 key match is the evidence that the UI will populate.

### Release notes

Murtuza writes `whats_new_ios_*.txt` himself now and they are good, but his
2.13.3 file folds in **2.13.2 only** — iOS skipped 2.13.1 as well, so the Adjust
pages editor, the largest feature iOS had not seen, would have shipped
unannounced. The iOS file is the three releases merged, scan editor first.
**When iOS skips more than one version, check every skipped file, not just the
newest.**

## What phased release actually throttles

Days 1-7 release to 1 / 2 / 5 / 10 / 20 / 50 / 100 percent of users — but **only
those on automatic updates**. Anyone who opens the App Store page and taps
Update gets the new build immediately, so customers can be told to update by
hand on day 1 regardless of the ramp. *Release this version to all users* on the
version page ends the ramp early. The store page itself can lag up to 24 hours
behind approval; that is cache, not a problem.

## If a 3.2 challenge ever recurs

The deciding question is whether *any* company can become a customer, not how
many currently are. Keep the Support URL pointing at a real product page with
public pricing or a demo request — that single link is what a reviewer uses to
test the claim. If Apple rejects twice on 3.2, take **Unlisted App
Distribution** rather than arguing a third time: the app keeps a permanent
direct link for customers and simply does not appear in search.

---

# Appendix B — iCloud broke iOS code signing (found and FIXED 2026-08-19)

**RESOLVED.** iCloud Desktop & Documents sync has been turned off and the stale
attributes stripped. Release builds now work from the repo in place. Kept here
because the failure is cryptic and costs an hour if it recurs.

**Symptom.** Any `flutter build ios` / `flutter build ipa` / Xcode archive fails:

```
Failed to codesign .../Flutter.framework/Flutter with identity <hash>.
  .../Flutter.framework/Flutter: replacing existing signature
  .../Flutter.framework/Flutter: resource fork, Finder information, or similar
  detritus not allowed
```

**Cause.** The repo lives in `~/Documents` and iCloud Drive was syncing that
folder. iCloud stamps `com.apple.FinderInfo` (plus `com.apple.fileprovider.fpfs#P`)
onto the directories it manages, and `codesign` refuses to sign anything
carrying it.

**Two red herrings, so nobody chases them again:**

- `com.apple.provenance` is on every file and looks like the obvious suspect.
  It is not the cause — a copy carrying only provenance signs fine. The
  offending attribute is `com.apple.FinderInfo`, and it sits on the *directory*,
  not the binary.
- `xattr -cr build/` appears to work but does not, *while sync is still on*.
  iCloud re-applies the attribute faster than the delete pass runs — one
  measured attempt went from 26 stamped paths to 42 *during* the strip.

**The fix that was applied** (in this order — the second step is not optional,
turning sync off does not clean up what is already stamped):

1. System Settings → Apple Account → iCloud → iCloud Drive →
   **Desktop & Documents Folders** → off. Confirm with:
   ```
   defaults read com.apple.finder FXICloudDriveDocuments   # want 0
   defaults read com.apple.finder FXICloudDriveDesktop     # want 0
   ```
2. Strip the ~66 attributes iCloud left behind:
   ```
   cd ~/Documents/LeoCoreMobile
   rm -rf leocore_mobile/build
   find . -xattrname com.apple.FinderInfo \
     -exec xattr -d com.apple.FinderInfo {} \; 2>/dev/null
   find . -xattrname 'com.apple.fileprovider.fpfs#P' \
     -exec xattr -d 'com.apple.fileprovider.fpfs#P' {} \; 2>/dev/null
   ```

**Verified 2026-08-19 after the fix:** `flutter build ios --release` and
`flutter build ipa --release --export-method app-store` both succeed from the
repo in place, and a full build leaves `find . -xattrname com.apple.FinderInfo`
at **0**.

**If it ever comes back**, check that count first — that one command tells you
whether this is the problem. The emergency workaround is to build from a copy
outside any synced folder (`flutter build` has no `--build-dir` flag):

```
DEST=/tmp/leocore_build
rsync -a --delete --exclude build/ --exclude .dart_tool/ --exclude ios/Pods/ \
  --exclude ios/.symlinks/ --exclude .git/ --exclude android/.gradle/ \
  ~/Documents/LeoCoreMobile/leocore_mobile/ "$DEST/"
cd "$DEST" && flutter pub get && flutter build ipa --release --export-method app-store
```

## Appendix C — installing on a device for a review recording

Registered devices (`GET /v1/devices`):

| Device | UDID | Status |
|---|---|---|
| HUSSAIN's iPhone (iPhone 12 Pro, iOS 18.7.8) | `00008101-00051DE60152001E` | ENABLED |
| Jamila iPhone 16 Pro Max, iOS 26.5.2 | `00008140-00161D140013C01C` | ENABLED |

After registering a new device, Xcode keeps using its **cached** profile and the
build silently omits the device. Clear the cache and rebuild:

```
mv ~/Library/Developer/Xcode/UserData/Provisioning\ Profiles/*.mobileprovision /tmp/backup/
cd /tmp/leocore_build && rm -rf build/ios/iphoneos && flutter build ios --release

# confirm the device is in the profile before installing
security cms -D -i build/ios/iphoneos/Runner.app/embedded.mobileprovision | \
  python3 -c "import sys,plistlib;p=plistlib.loads(sys.stdin.buffer.read());print(len(p['ProvisionedDevices']))"

xcrun devicectl device install app --device <UDID> build/ios/iphoneos/Runner.app
xcrun devicectl device process launch --device <UDID> sek.leocore.erp
```

The device also needs **Developer Mode** on (Settings → Privacy & Security →
Developer Mode), which only appears in Settings after a Mac has connected once.

## Appendix E — capturing App Store screenshots from a device

The iPhone 16 Pro Max shoots at **1320 x 2868 with no alpha**, which is exactly
the 6.9" App Store requirement, so a device capture drops straight in with no
resizing and no alpha-stripping. That is how `07_attach_docs.png` was made.

**Use Xcode, not libimobiledevice.** `brew install libimobiledevice` gives you
`idevicescreenshot`, and it will see the device and read `ideviceinfo` fine, but
on iOS 26 it fails with:

```
Could not start screenshotr service: Invalid service
```

That is not a missing developer disk image — `ideviceimagemounter list` shows
the DDI mounted with `Status: Complete`. On iOS 17+ Apple moved the developer
services behind RemoteXPC and libimobiledevice 1.4.0 still looks for them on the
old lockdown port. `pymobiledevice3` does handle iOS 17+, but needs a root
tunnel, so it is no help where `sudo` cannot prompt.

Xcode's **Window > Devices and Simulators > Take Screenshot** works on any iOS
version and saves to the Desktop at full resolution. It can be driven from a
script, which is useful for taking a series while someone navigates the phone:

```
osascript -e 'tell application "Xcode" to activate' \
  -e 'tell application "System Events" to tell process "Xcode"
        set g to splitter group 1 of splitter group 1 of window "Devices"
        repeat with e in (UI elements of g)
          try
            repeat with b in (UI elements of e)
              if (role of b) is "AXButton" and ((title of b) as string) is "Take Screenshot" then
                click b
              end if
            end repeat
          end try
        end repeat
      end tell'
```

This needs the terminal app to hold Accessibility permission (System Settings >
Privacy & Security > Accessibility). Without it every UI-scripting call fails
with "not allowed assistive access".

Apple rejects screenshots that show only a login screen, a splash screen or an
empty form, so put real data on screen before capturing. For `07` that meant a
looked-up document plus a queued file whose name matches it.

**The Simulator also works, and needs no physical device.** The **iPhone 17 Pro
Max** simulator renders at exactly 1320 x 2868, so it drops in like a device
capture. That is how `02_products.png` was reshot for 2.9.0:

```
xcrun simctl boot "iPhone 17 Pro Max"
xcrun simctl install <udid> build/ios/iphonesimulator/Runner.app
# clean, consistent status bar - Apple's own marketing time
xcrun simctl status_bar <udid> override --time "09:41" \
  --batteryState charged --batteryLevel 100 \
  --cellularMode active --cellularBars 4 --wifiMode active --wifiBars 3
xcrun simctl io <udid> screenshot shot.png
```

**Two gotchas:**

1. **Simulator captures carry an alpha channel and App Store Connect rejects
   them.** Device captures do not, which is why this never came up before. There
   is no ImageMagick or PIL on this machine and a `sips` PNG->BMP->PNG round trip
   *keeps* the alpha, so strip it with CoreGraphics - see
   `deopaque.swift` in the session scratchpad, or inline:
   `CGContext(..., bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)`, draw the
   image, re-encode. Verify with `sips -g hasAlpha`.
2. **Two screenshots in one set cannot share a `fileName`.** Reserving an upload
   whose name matches an existing shot fails with a misleading *"An unexpected
   error occurred on the server side"*. Upload under a new name
   (`02_products_290.png`), then delete the old one and re-order the set with
   `PATCH /v1/appScreenshotSets/{id}/relationships/appScreenshots`, which takes
   the full ordered id list.

## Appendix D — App Store Connect API without altool

`xcrun altool --generate-jwt` does not work in Xcode 26. Sign the ES256 JWT
directly instead — `openssl` plus a DER→raw signature conversion is enough, and
needs no third-party Python packages. Working script:
`store_assets/asc_jwt.py`.
