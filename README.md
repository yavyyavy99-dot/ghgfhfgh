# GMAIL MACRO

Upload the **contents** of this ZIP directly to the root of a new GitHub repository.

The repository root must contain:
- `codemagic.yaml`
- `project.yml`
- `GmailMacro/ContentView.swift`
- `GmailMacro/Info.plist`
- `GmailMacro/Assets.xcassets/`

In Codemagic, add the repository and run workflow `ios-gmail-macro-unsigned`.
The build generates an unsigned IPA for signing with Sideloadly and your Apple Account.

This prototype supports selecting text files and copying text/reply templates. iOS does not permit global M/N hotkeys or background automation inside Discord for ordinary apps.
