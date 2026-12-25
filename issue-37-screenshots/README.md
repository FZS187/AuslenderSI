# Mobile readability · [#37](https://github.com/FZS187/AuslenderSI/issues/37)

The screenshots show the student permit guide with Slovenian navigation and Serbian instructions at default text size. The baseline is `f76639b`.

| Screen | Before | After |
| --- | --- | --- |
| 320px · Steps and navigation | ![Before](before-320-steps.png) | ![After](after-320-steps.png) |
| 320px · Step instructions | ![Before](before-320-detail.png) | ![After](after-320-detail.png) |
| 375px · Steps and navigation | ![Before](before-375-steps.png) | ![After](after-375-steps.png) |
| 375px · Step instructions | ![Before](before-375-detail.png) | ![After](after-375-detail.png) |
| 430px · Steps and navigation | ![Before](before-430-steps.png) | ![After](after-430-steps.png) |
| 430px · Step instructions | ![Before](before-430-detail.png) | ![After](after-430-detail.png) |

## Browser checks

Playwright ran headless Chrome in guest mode with mocked API responses based on the repository seed. Each width was checked in Slovenian, Serbian and English with the root font size set to 100%, 150% and 200%.

The checks covered sign-in, registration, the procedure list, roadmap, step details, documents, the login prompt and all five navigation tabs. They checked horizontal overflow and whether scrolling brought the last step, last document and step completion button into reach. Authenticated profiles and physical device font settings were outside this run.
