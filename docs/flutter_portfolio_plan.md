# Flutter Portfolio: Implementation Plan

**Owner:** Ahmed Khaled Gamal, Senior Flutter Developer
**Target:** Flutter Web (mobile, tablet, desktop)
**Design source:** `senior_flutter_developer_portfolio.html`
**Content source:** `ahmed_khaled_portfolio.html` (refined copy and accuracy fixes)

## 1. Goals and acceptance criteria

- The colors, typography, radii, borders and shadows match the original design.
- There is no horizontal overflow at any width from 320 to 1920 px.
- Header tabs scroll smoothly to their section, and the active tab follows the scroll.
- Visitors can download the CV, open LinkedIn and GitHub, start a WhatsApp chat and email me.
- My own photo appears in the hero.

## 2. Decisions to make first

**Package.** Use `flutter_screenutil`. The similarly named `screen_utils` is a different package with little published information.

**Responsiveness.** ScreenUtil scales values; it does not rearrange layouts. Used alone on a wide monitor, it makes text and spacing far too large. Therefore:

- Breakpoints (`LayoutBuilder`) decide the layout.
- ScreenUtil fine-tunes sizes inside each breakpoint.

**Web trade-off.** Flutter draws to a canvas, so search indexing and link previews are weaker than with HTML, and the first load is heavier. Keep meta tags and a loading screen in `web/index.html`, and keep the HTML version as a fallback for applications.

**State.** `ValueNotifier` is enough for the active section. BLoC or Riverpod would be unnecessary here.

## 3. Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_screenutil: ^5.9.3
  url_launcher: ^6.3.0
  web: ^1.1.0

flutter:
  uses-material-design: true
  assets:
    - assets/images/
  fonts:
    - family: PlusJakartaSans
      fonts:
        - asset: assets/fonts/PlusJakartaSans-Regular.ttf
        - asset: assets/fonts/PlusJakartaSans-Medium.ttf
          weight: 500
        - asset: assets/fonts/PlusJakartaSans-SemiBold.ttf
          weight: 600
        - asset: assets/fonts/PlusJakartaSans-Bold.ttf
          weight: 700
    - family: JetBrainsMono
      fonts:
        - asset: assets/fonts/JetBrainsMono-Regular.ttf
        - asset: assets/fonts/JetBrainsMono-Medium.ttf
          weight: 500
        - asset: assets/fonts/JetBrainsMono-SemiBold.ttf
          weight: 600
```

Bundling the fonts avoids a flash of fallback text. Add an Arabic font (for example Cairo) as `fontFamilyFallback` for «اشرحهالي».

## 4. Project structure

```
assets/
  images/profile.jpg
  fonts/
web/
  index.html
  Ahmed_Khaled_CV.pdf
lib/
  main.dart
  app.dart
  core/
    theme/        app_colors.dart, app_text_styles.dart, app_theme.dart
    responsive/   breakpoints.dart
    utils/        link_launcher.dart, cv_download.dart
  data/           profile.dart, projects.dart, apps.dart, experience.dart, skills.dart
  features/portfolio/
    portfolio_page.dart
    scroll_controller.dart
    sections/     hero, case_studies, experience, skills, blueprint,
                  published_apps, ai_workflow, contact
    widgets/      nav_bar, bento_card, chip_tag, case_dialog, social_button
```

All text and links live in `data/`, so updating content never touches widgets.

## 5. Design tokens

| Token | Value | Use |
|---|---|---|
| `canvas` | `#F8FAFC` | Page background |
| `surface` | `#FFFFFF` | Cards |
| `brand` | `#1E293B` | Primary text, dark blocks |
| `brandDark` | `#0F172A` | Headings |
| `brandMuted` | `#475569` | Body text |
| `accent` (`mint` in HTML) | `#2563EB` | Links, main buttons |
| `secondary` (`coral` in HTML) | `#0284C7` | Defined but barely used |
| `border` | `#E2E8F0` at 80% | Card borders |

- **Type:** Plus Jakarta Sans for text, JetBrains Mono for tags and metrics.
- **Scale:** H1 30/36/40, H2 24/30, card title 20, body 14 to 18, tag 11 to 12.
- **Radii:** large blocks 24, cards 20, small cards 16, buttons 12, chips fully round.
- **Card shadow:** `(0,8) blur 24 spread -6` at 6% and `(0,2) blur 6 spread -1` at 4%, both `#0F172A`.
- **Content width:** 1024 px maximum, with 20 px padding on mobile and 32 px above it.

## 6. Responsive strategy

| Breakpoint | Width | Design size | Layout |
|---|---|---|---|
| Mobile | under 640 | 390 × 844 | One column, drawer menu |
| Tablet | 640 to 1023 | 834 × 1194 | Two-column grids |
| Desktop | 1024 and up | 1440 × 900 | Full navigation, 4-column grids |

```dart
LayoutBuilder(
  builder: (context, constraints) {
    final w = constraints.maxWidth;
    final design = w < 640
        ? const Size(390, 844)
        : w < 1024
            ? const Size(834, 1194)
            : const Size(1440, 900);
    return ScreenUtilInit(
      designSize: design,
      minTextAdapt: true,
      builder: (_, __) => const PortfolioApp(),
    );
  },
);
```

- Clamp scaled values, for example `16.sp.clamp(14, 18)`.
- Use `.w` for horizontal spacing and `.r` for radii. Avoid `.h` for web spacing, because short browser windows squash it.
- Use `Wrap` for chips and buttons. Avoid fixed card heights.
- Test resizing the window across breakpoints, since this is where stale scaled values show up.

## 7. Smooth scrolling and tabs

Tabs: Case studies, Experience, Skills, Architecture, Apps, Contact.

Use one `SingleChildScrollView` with a `Column`, so every section has a live `GlobalKey`. The page is short enough that lazy building is not needed.

```dart
Future<void> scrollTo(GlobalKey key) async {
  final target = key.currentContext;
  if (target == null) return;
  await Scrollable.ensureVisible(
    target,
    duration: MediaQuery.disableAnimationsOf(target)
        ? Duration.zero
        : const Duration(milliseconds: 600),
    curve: const Cubic(0.22, 1, 0.36, 1),
  );
}
```

- **Active tab:** listen to the `ScrollController`, find the last section above the header line, and update a `ValueNotifier<int>`. Select the last tab when the page reaches the bottom.
- **During a tab click:** pause that listener so the indicator does not flicker through sections.
- **Header:** frosted glass with `ClipRect` and `BackdropFilter` (blur 14). Offset scroll targets by its height.
- **Motion:** animate the tab indicator (200 ms) and card hover (lift 3 px, 280 ms).
- **Performance:** wrap heavy sections in `RepaintBoundary`, use `const` widgets and keep blur to the header only.

## 8. Contact links and CV

| Action | Target |
|---|---|
| LinkedIn | `https://www.linkedin.com/in/ahmed-khaled-64712b184/` |
| WhatsApp | `https://wa.me/201020735224?text=Hi%20Ahmed%2C%20I%20saw%20your%20portfolio.` |
| Email | `mailto:ahmedkhaled1234991@gmail.com` |
| GitHub | `https://github.com/ahmedkhaled1234991` |

Open links with `launchUrl(uri, mode: LaunchMode.externalApplication)` and show a `SnackBar` if it fails. Place LinkedIn, WhatsApp and **Download CV** in both the hero and the contact section.

For the CV, put the PDF in `web/` and trigger a browser download:

```dart
import 'package:web/web.dart' as web;

void downloadCv() {
  final anchor = web.HTMLAnchorElement()
    ..href = 'Ahmed_Khaled_CV.pdf'
    ..download = 'Ahmed_Khaled_CV.pdf';
  web.document.body!.append(anchor);
  anchor.click();
  anchor.remove();
}
```

This is web-only. If native builds are added later, put it behind a conditional import.

## 9. Profile photo

- Save it as `assets/images/profile.jpg`: square, at least 600 × 600, under 150 KB.
- Show it at 112 px on mobile and 144 px on desktop, radius 24, `BoxFit.cover`.
- Add a semantic label and an `errorBuilder` that shows the initials "AK".

## 10. Delivery phases

| Phase | Work | Estimate |
|---|---|---|
| 1 | Setup, theme, fonts, data models | 0.5 day |
| 2 | Responsive shell, header, scrolling | 1 day |
| 3 | Hero, case studies, dialogs | 1.5 days |
| 4 | Remaining sections | 1.5 days |
| 5 | CV, social links, photo | 0.5 day |
| 6 | Testing, accessibility, performance | 1 day |
| 7 | Deployment | 0.5 day |

**Total:** about 6.5 working days for one developer.

## 11. Testing and quality

- `flutter analyze` reports no warnings.
- Widget tests cover 320, 390, 768, 1024 and 1440 px with no overflow.
- Tests cover tab navigation and the link targets.
- Manual checks on Chrome, Safari, Firefox, Android and iOS: scrolling, CV download, WhatsApp.
- Keyboard focus is visible, images and icon buttons have labels, and text can be selected with `SelectionArea`.

## 12. Deployment

```bash
flutter build web --release --wasm
```

Deploy `build/web` to Firebase Hosting, Vercel or GitHub Pages (set `--base-href` for a project page). Add the title, description, Open Graph tags and favicon in `web/index.html`, then check the link preview and load time on a real phone.

## 13. Needed before starting

- [ ] Profile photo
- [ ] Final CV as a PDF (it will be publicly downloadable, so check what personal details it includes)
- [ ] Confirmation of the Easacc end date and current availability
- [ ] Evidence for the 157ms and under 70MB figures
