# Improve mobile procedure cards and step details

Closes #20

## Changes

- Wrap procedure names at 16–18 px and keep the whole card tappable.
- Show a summary and expandable topics in a keyboard-accessible dialog with one scrolling region. Render the complete Markdown when topics are unavailable.
- Show the fallback language once per guide. Group document roles by ID and display conditions, download links and sources. Reuse existing step and document progress.

## Verification

- `npm.cmd run lint`, `npm.cmd run build` and `git diff --check` passed.
- Chrome with emulated mobile viewports at 320, 375 and 430 px. Checked Slovenian, English and Serbian as a guest. Screenshots below show Slovenian with Serbian content from the #25 seed (3ea54bf) served through mocked API responses.
- Checked all nine topics in step one, the full Markdown fallback, conditional documents, the PDF link target, guest sign-in prompt and Escape navigation. No horizontal overflow in the dialog or nested scrollbars. The external PDF was not downloaded.
- Signed in with a temporary account against local Supabase with the ten-step guide on main. Verified document and step progress after reload and on the shared checklist. Removed the test account.

## Screenshots

### 320 px

| Screen | Before | After |
| --- | --- | --- |
| Procedure | ![Before](before-320-card.png) | ![After](after-320-card.png) |
| First step | ![Before](before-320-step.png) | ![After](after-320-step.png) |

[Expanded instructions](after-320-expanded.png) · [Documents and PDF link](after-320-documents.png)

### 375 px

| Screen | Before | After |
| --- | --- | --- |
| Procedure | ![Before](before-375-card.png) | ![After](after-375-card.png) |
| First step | ![Before](before-375-step.png) | ![After](after-375-step.png) |

[Expanded instructions](after-375-expanded.png) · [Documents and PDF link](after-375-documents.png)

### 430 px

| Screen | Before | After |
| --- | --- | --- |
| Procedure | ![Before](before-430-card.png) | ![After](after-430-card.png) |
| First step | ![Before](before-430-step.png) | ![After](after-430-step.png) |

[Expanded instructions](after-430-expanded.png) · [Documents and PDF link](after-430-documents.png)
