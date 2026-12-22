# AppDevPE: The "Pro Enough" Guide to App Development, from Idea to App Store

A friendly, practical guide to making a phone app and getting it into people's hands: picking an idea, designing it, building it in SwiftUI, testing it, passing review and looking after it. No gatekeeping, no Apple or Android tribalism.

## Files in This Repository

- **[`pro-enough-app-development-guide.md`](pro-enough-app-development-guide.md)**: Full Markdown source (with Mermaid diagrams, tables and exercises).
- **[`pro-enough-app-development-guide.html`](pro-enough-app-development-guide.html)**: Standalone, offline, print-ready HTML handout.
- **[`pro-enough-app-development-guide.pdf`](pro-enough-app-development-guide.pdf)**: Ready-to-share PDF version.
- **[`code/Lendling/`](code/Lendling)**: The guide's running project, a complete SwiftUI app with unit and UI tests. Open `Lendling.xcodeproj` in Xcode 27.
- **[`code/Networking/`](code/Networking)**: A small, tested networking package (`swift test`).
- **[`code/Snippets/`](code/Snippets)**: The shorter examples from Parts 3 and 5. They compile; StoreKit and Keychain weren't run.
- **[`figures/`](figures)**: The drawings, and the script that makes them.

## What's Inside

1. **Part 1: Before You Write Code.** What an app is, checking an idea, the one-page spec, native vs. cross-platform vs. web, accounts and real costs.
2. **Part 2: Design That Works in the Hand.** Platform guidelines, text and color, accessibility, folding phones and resizable windows.
3. **Part 3: SwiftUI From Zero.** Swift basics, views, state, lists and forms, saving data, networking, errors, permissions, notifications and a small architecture.
4. **Part 4: One App, Start to Finish.** Lendling, an app that remembers what you've lent, from one-page spec to store-ready checklist.
5. **Part 5: Making It Solid.** Debugging, performance, security, privacy, payments, AI coding agents, versions, signing and CI.
6. **Part 6: Shipping, and After.** TestFlight and Play testing, the store listing, review, launch, support, a "now what?" playbook, and when to stop.
7. **Appendices.** Cheat sheet, glossary, where to learn more, and answers.

## Building the Example App

```bash
cd code/Lendling
xcodebuild test -project Lendling.xcodeproj -scheme Lendling \
  -destination 'platform=iOS Simulator,name=iPhone 17' CODE_SIGNING_ALLOWED=NO
```

`com.example.lendling` is a placeholder bundle ID. Change it before you sign anything. The app was tested on simulators only and has never been submitted to a store.

## Read It Online

The latest edition of every guide in the series is at **[proenough.com/guides](https://proenough.com/guides/)**.

## Suggest a Change

Corrections and improvements are welcome. [Open an issue](../../issues/new/choose) to flag a mistake, or send a pull request that edits `pro-enough-app-development-guide.md` (the HTML and PDF are rebuilt after merging). See [`CONTRIBUTING.md`](CONTRIBUTING.md) for the details.

## License

© 2026 Sam Posten, ProEnough LLC. Licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) (see [`LICENSE`](LICENSE)). You're free to read, print, share, and adapt it, including for classes and workshops, as long as you credit "Sam Posten, ProEnough LLC (proenough.com)" and share adapted versions under the same license.
