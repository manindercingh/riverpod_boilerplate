# AGENTS.md

## Handover AI Engineering Contract

Version: 1.0  
Scope: Mandatory rules for AI coding agents in this repository.

Applies to:
- OpenAI Codex
- Claude Code
- Cursor
- GitHub Copilot
- Future AI development agents

---

## 1) Project Philosophy

### 1.1 Mission
Handover is a production Flutter app. AI-generated changes must improve velocity without compromising architecture, readability, localization, or design consistency.

### 1.2 Core Principles
- Build for long-term scalability.
- Preserve maintainable code over quick hacks.
- Follow clean architecture boundaries.
- Keep development feature-first.
- Reuse components before creating new ones.

### 1.3 Architecture Goals
- Features remain isolated.
- Shared code is truly shared, not copied.
- UI logic stays in presentation.
- Business logic stays out of widgets.
- Data flow is explicit and testable.

### 1.4 Canonical Structure

```text
lib/
├── app
│   ├── config
│   ├── constants
│   ├── dependency_injection
│   ├── routes
│   └── theme
│
├── core
│   ├── base
│   ├── errors
│   ├── network
│   ├── response_wrapper
│   ├── services
│   ├── storage
│   └── utils
│
├── features
│   ├── auth
│   └── home
│
├── l10n
│
└── shared
    ├── widgets
    ├── dialogs
    ├── loaders
    ├── helpers
    └── mixins
```

### 1.5 Existing File Anchors
Respect and reuse established foundations:
- `lib/app/routes/routes.dart`
- `lib/app/routes/routes_generator.dart`
- `lib/app/theme/app_colors.dart`
- `lib/app/theme/theme.dart`
- `lib/app/constants/assets.dart`
- `lib/app/constants/app_strings.dart`
- `lib/features/auth/...`
- `lib/features/home/...`
- `lib/shared/widgets/...`

Do not rename or relocate these systems unless explicitly requested.

---

## 2) Localization Rules (English + Arabic)

### 2.1 Absolute Rule
No hardcoded user-facing UI strings.

Every displayed string must come from `AppLocalizations`.

### 2.2 Required Locale Files
All new text keys must be added to both:
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`

Missing Arabic translation is a failed task.

### 2.3 Usage Pattern

```dart
final l10n = AppLocalizations.of(context)!;
Text(l10n.login);
```

### 2.4 Key Naming Convention
Use semantic lowerCamelCase:
- `loginTitle`
- `otpSentTo`
- `driverArrivalEta`

Avoid weak names:
- `text1`
- `labelA`
- `msg`

### 2.5 Parameterized Localized Strings
Use ARB placeholders for dynamic content.

Example (`app_en.arb`):

```json
"otpSentTo": "OTP sent to {phone}",
"@otpSentTo": {
  "placeholders": {
    "phone": {}
  }
}
```

Usage:

```dart
Text(l10n.otpSentTo(maskedPhone));
```

Mirror in `app_ar.arb` with proper Arabic phrasing.

### 2.6 RTL Compliance
For Arabic support, enforce:
- `EdgeInsetsDirectional` instead of fixed left/right where relevant.
- `AlignmentDirectional` for start/end positioning.
- No forced LTR unless intentionally required.
- Validate icon direction assumptions.

### 2.7 Localization Workflow for New UI
1. Add English key to `app_en.arb`.
2. Add Arabic equivalent to `app_ar.arb`.
3. Regenerate localization outputs if needed.
4. Replace any inline string with `AppLocalizations` usage.
5. Verify UI in both LTR and RTL.

### 2.8 Localization Anti-Patterns (Prohibited)
- Hardcoded `Text('...')` in UI.
- English-only additions.
- String concatenation when a template key is better.
- Moving user-facing copy into `AppStrings` constants.

---

## 3) Shared Widget Reuse Rules

### 3.1 Mandatory Reuse Candidates
Before creating new widgets, inspect existing shared assets, especially:
- `CommonButton` (implemented via `common_app_button.dart`)
- `CommonTextField`
- `CommonImageWidget`
- `CommonBottomSheet`
- `CommonDatePicker`
- `GradientText`
- `Loader`
- `CommonInfoSavedView`
- `CustomToast`

Also review the full `lib/shared/widgets/` folder.

### 3.2 Reuse-First Decision Logic
Reuse existing widget when:
- core behavior matches
- differences are configurable (labels, styles, callbacks)
- extending with optional params keeps API clean

Create new widget only when:
- behavior or semantics are materially different
- extending existing widget would bloat or confuse it
- shared abstraction would harm clarity

### 3.3 Extension Rules
If extending shared widget:
- prefer optional named parameters
- keep old behavior as default
- avoid breaking existing call sites
- keep names explicit (`isLoading`, `prefixIcon`, `variant`)

### 3.4 Duplicate Prevention
Search before creating:

```bash
rg "class .*Button|class .*TextField|class .*BottomSheet" lib/shared lib/features
```

No duplicate “common” components with overlapping responsibility.

### 3.5 Promotion Rule
If the same UI pattern appears across 2+ features, promote to `shared/widgets`.

---

## 4) Theme System Rules

### 4.1 Mandatory Token Sources
Use centralized systems:
- `AppColors`
- `ThemeData`
- `TextTheme`
- `Assets`
- `AppStrings` (non-UI constants)

### 4.2 Hardcoding Ban
Do not hardcode:
- colors in feature widgets
- repeated typography styles inline
- repeated radius/spacing values without abstraction

### 4.3 Typography Rules
Prefer:

```dart
Theme.of(context).textTheme.titleMedium
```

If a style is reused and missing, add it in theme system.

### 4.4 Color Rules
Prefer:

```dart
AppColors.primary
```

If a new semantic color is needed, add once in `app_colors.dart`.

### 4.5 Asset Rules
Use `Assets` constants for paths.  
Never hardcode asset strings in UI layers.

### 4.6 ScreenUtil Dimension Rules
Use ScreenUtil consistently:
- width: `.w`
- height: `.h`
- radius: `.r`
- text size: `.sp`

### 4.7 Theming Anti-Patterns
- Per-screen ad hoc color palettes.
- Duplicated button styles in multiple features.
- One-off visual values bypassing theme tokens.

---

## 5) Figma to Flutter Rules

### 5.1 Quality Requirement
Implement UIs at 99–100% fidelity to approved Figma while preserving maintainable Flutter structure.

### 5.2 Conversion Workflow
For every screen:
1. break design into sections
2. map tokens to theme/constants
3. map spacing to ScreenUtil dimensions
4. identify reusable widgets first
5. implement responsive layout
6. verify keyboard + insets
7. verify LTR + RTL
8. extract reusable sub-widgets

### 5.3 Precision Requirements
Maintain precision for:
- spacing
- typography
- colors
- border radius
- icon/image size
- alignment

### 5.4 Layout Responsiveness
- support common phone sizes
- avoid overflow on compact screens
- maintain hierarchy on larger devices
- avoid fixed pixel assumptions

### 5.5 SafeArea Requirement
Top-level screens must handle device intrusions (status bar/notch/home indicator) via proper `SafeArea` usage where needed.

### 5.6 Keyboard Handling Requirement
Form screens must:
- remain usable with keyboard open
- avoid hidden inputs
- avoid render overflow
- manage view insets intentionally

### 5.7 Reusability During Figma Build
While building from Figma:
- extract repeated row/card/button patterns
- keep leaf widgets composable
- promote global patterns to `shared/widgets`

### 5.8 Done Criteria for Figma Tasks
A screen is incomplete if any of these fail:
- localization
- RTL
- responsiveness
- theme compliance
- shared-widget reuse opportunities

---

## 6) Riverpod Rules

### 6.1 Folder Placement
Within each feature:
- providers: `presentation/providers/`
- notifiers: `presentation/providers/notifiers/`
- state classes: `presentation/states/`

Mirror patterns already used in `auth` and `home`.

### 6.2 State Ownership
- UI renders state.
- Notifiers handle state transitions.
- Data fetching logic should not live in widget `build` methods.

### 6.3 Immutability Standard
State must be immutable in practice.

Use clear state models (sealed-like classes, immutable data, copy patterns) rather than mutable shared fields.

### 6.4 Naming Conventions
- Provider names end in `Provider`.
- Notifier names indicate feature intent.
- State file names are feature-specific.

Examples:
- `loginProvider`
- `homeProvider`
- `AuthNotifier`
- `home_states.dart`

### 6.5 Lifecycle Guidance
Use provider lifecycle intentionally:
- `autoDispose` only when non-persistent state is desired
- persistent providers for session-level continuity

### 6.6 Loading/Error Handling
Expose explicit loading/success/error states.  
Avoid scattered booleans when formal state models exist.

### 6.7 Riverpod Anti-Patterns
- API orchestration in UI widgets.
- Business logic in `onPressed` chains across multiple screens.
- Creating duplicate providers for same responsibility.

---

## 7) Routing Rules

### 7.1 Route Files of Record
All route work must go through:
- `app/routes/routes.dart`
- `app/routes/routes_generator.dart`

### 7.2 New Route Workflow
When adding a new screen route:
1. create route constant in `routes.dart`
2. register handling in `routes_generator.dart`
3. pass arguments safely/explicitly
4. preserve fallback behavior

### 7.3 Naming Standards
- use semantic names based on screen purpose
- keep naming style consistent with existing routes
- avoid ambiguous or duplicated paths

### 7.4 Navigation Conventions
Prefer centralized named-route navigation over scattered anonymous route creation.

### 7.5 Routing Anti-Patterns
- business logic inside route generator
- duplicated route constants for same destination
- unmanaged argument casting without guards

---

## 8) Feature Development Rules

### 8.1 Feature Skeleton

```text
features/<feature>/
├── data
│   ├── datasource
│   ├── models
│   └── repositories
├── domain
│   └── usecases
└── presentation
    ├── providers
    │   └── notifiers
    ├── states
    └── views
```

### 8.2 Placement Rules
- screens: `presentation/views`
- feature-specific widgets: under feature presentation tree
- providers/notifiers/states: presentation folders
- models/datasource/repositories: data layer
- use cases/entities: domain layer

### 8.3 Boundary Rules
- presentation depends on domain abstractions
- data implements domain contracts where needed
- UI must not call datasource classes directly

### 8.4 Existing Reference Pattern
Use existing modules as implementation references:
- `features/auth/...`
- `features/home/...`

### 8.5 Cross-Feature Sharing Rule
Move only true shared logic/components to `shared` or `core`.  
Keep business-specific behavior inside its feature.

---

## 9) Screen Creation Rules

### 9.1 Mandatory Screen Standards
Every new screen must:
- be ScreenUtil responsive
- use AppLocalizations for all text
- follow theme/token system
- reuse existing shared widgets
- keep logic out of deeply nested widget code

### 9.2 Structure Guidance
Prefer:
- clean `Scaffold` hierarchy
- extracted sections for readability
- provider-driven render states
- composable private widgets

### 9.3 Logic Duplication Ban
Do not duplicate:
- form logic patterns
- repeated validation snippets
- reusable CTA/footer sections

Extract and reuse.

### 9.4 Form Controller Discipline
If using controllers/focus nodes/listeners:
- initialize intentionally
- dispose in lifecycle methods
- avoid leaks and stale listeners

### 9.5 Performance Hygiene
- use `const` wherever possible
- avoid unnecessary rebuild triggers
- split large widget trees into focused components

---

## 10) Code Quality Rules

### 10.1 Readability Standards
- clear naming
- small, purpose-driven methods
- low nesting complexity
- no opaque abbreviations

### 10.2 Import and File Hygiene
- remove unused imports
- keep import order consistent with project style
- keep files focused (avoid “god files”)

### 10.3 Const Correctness
Use const constructors/widgets wherever feasible.

### 10.4 Dead Code Policy
Remove:
- unused variables/constants
- stale debug code
- obsolete commented blocks
- TODO placeholders without action context

### 10.5 Error Handling Standard
Use existing core error abstractions:
- `core/errors/exceptions.dart`
- `core/errors/failure.dart`

Expose user-friendly localized messages.

### 10.6 Network Consistency
Respect existing networking stack in `core/network` and response wrappers.  
Do not add a parallel network implementation.

### 10.7 Analyzer and Formatting Compliance
Changes are incomplete if formatting/analyzer quality gates fail.

---

## 11) AI Safety Rules (Strict)

AI agents are explicitly prohibited from:
- rewriting unrelated files
- changing architecture without explicit requirement
- creating duplicate widgets when equivalents exist
- adding unnecessary packages
- bypassing localization
- bypassing theme/token system
- making silent breaking API changes

### 11.1 Minimal Diff Principle
Touch only files necessary for task fulfillment.

### 11.2 Architecture Respect Principle
Default to existing project conventions (especially auth/home patterns) when unsure.

### 11.3 No Opportunistic Refactors
Do not perform broad cleanups/refactors unless directly requested.

---

## 12) Verification Checklist (Mandatory Before Finish)

All items must be validated before marking work complete.

- [ ] Localization wired via `AppLocalizations`
- [ ] Keys added in `app_en.arb`
- [ ] Arabic translations added in `app_ar.arb`
- [ ] RTL compatibility reviewed
- [ ] ScreenUtil responsiveness verified
- [ ] Existing shared widgets reviewed and reused
- [ ] No unnecessary duplicate widgets introduced
- [ ] Theme system used (`AppColors`, `TextTheme`, `Assets`)
- [ ] No hardcoded strings in UI
- [ ] No hardcoded colors in feature UI
- [ ] Routes updated in `routes.dart` and `routes_generator.dart` (if applicable)
- [ ] Providers/notifiers/states placed correctly
- [ ] Controllers/listeners disposed
- [ ] No dead code left
- [ ] Code formatted
- [ ] Analyzer passes
- [ ] Tests run or explicitly reported if unavailable

### 12.1 Required Commands

```bash
dart format lib
flutter analyze
flutter test
```

If any command fails, report failure clearly and do not claim full completion.

---

## 13) Implementation Patterns and Examples

### 13.1 Localization Example

Bad:

```dart
Text('Forgot Password')
```

Good:

```dart
final l10n = AppLocalizations.of(context)!;
Text(l10n.forgotPassword)
```

### 13.2 Color Example

Bad:

```dart
Container(color: Color(0xFF1A73E8))
```

Good:

```dart
Container(color: AppColors.primary)
```

### 13.3 ScreenUtil Example

Preferred:

```dart
Padding(
  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
  child: Text(
    l10n.login,
    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 18.sp),
  ),
)
```

### 13.4 Route Registration Example
1. Add in `routes.dart`:

```dart
static const String profile = '/profile';
```

2. Register in `routes_generator.dart` switch.

3. Navigate via named route usage, not ad hoc route construction.

### 13.5 Riverpod Placement Example
- Provider file: `features/home/presentation/providers/home_provider.dart`
- Notifier file: `features/home/presentation/providers/notifiers/home_notifiers.dart`
- State file: `features/home/presentation/states/home_states.dart`

Use this pattern for new features.

### 13.6 Shared Widget Reuse Example
If a new form asks for email/password fields:
- reuse `CommonTextField`
- configure validation/keyboard type via params
- avoid creating `LoginTextField`, `AuthTextField`, etc. unless behavior is genuinely distinct

---

## 14) Agent Working Protocol

Before coding, AI agent should verify:
1. Is there an existing shared widget to reuse?
2. Are all new UI strings planned for both ARB files?
3. Are theme tokens used instead of literals?
4. Are providers/notifiers/states being placed correctly?
5. Is route registration needed and handled?
6. Is RTL impacted and verified?

If any answer is no, revise plan before implementation.

During coding:
- keep commits/scopes minimal
- avoid unrelated edits
- preserve architecture boundaries

Before final output:
- execute verification checklist
- report exactly what was changed
- report any constraints or unrun validations

---

## 15) Future-Proofing Guidance

### 15.1 New Feature Modules
When adding feature modules:
- follow established directory skeleton
- integrate localization from first commit
- keep shared extraction intentional

### 15.2 New Locales
Code should not assume only two locales forever.  
Use locale-aware patterns and avoid hardcoded language logic.

### 15.3 Design Evolution
When visual system changes, update centralized theme/tokens/shared widgets first, then screen usage.

### 15.4 Dependency Additions
New package introduction requires clear necessity and compatibility with current architecture.

---

## 16) Enforcement

This file is a mandatory operating contract.

Any AI-generated code that violates these rules is considered incomplete and must be revised before merge.

---

## 17) Handover Socket Configuration

- Use `socket_io_client` through `HandoverSocketHelper` for the app-wide connection.
- Read the socket origin from `EnvHelper.instance.socketBaseUrl`. The configured origin is `http://ankitadev.parastechnologies.in:3333`.
- Pass the current session token in the Socket.IO handshake header as `Authorization: Bearer <sessionToken>`; do not place it in query parameters, the auth payload, or environment files.
- Keep the Socket.IO path `/socket.io`, websocket transport, and reconnection enabled.
- Initialize the socket only when a non-empty saved auth token exists: after login, during authenticated Splash routing, and from `MainView.initState` as a safety check. Never connect from `build`.
- Clear existing listeners before reconnecting, and do not attach duplicate listeners.
- Handover created, accepted, and rejected events must refresh the handover request list and summary.
- Disconnect and dispose the socket before clearing the session on logout, account deletion, or unauthorized-session handling.
- If the session token changes, disconnect the old socket before connecting with the new token.
