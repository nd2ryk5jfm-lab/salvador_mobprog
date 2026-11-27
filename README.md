# salvador_mobrpog

A new Flutter project.

# Lab Activity 0B: Discussion
**Experience:**
Creating my first Flutter application was straightforward once the setup was ready. I used the Flutter: New Project command in VS Code with the Empty Application template, then opened lib/main.dart and ran the app. Seeing "Hello World!" appear on screen confirmed that I could create, configure, and run a Flutter app on my own.
**Challenges:**
The main challenge was device selection. My project had no web or Windows platform support, so flutter run could not find a device to run on. I also had to find the Flutter commands in VS Code, which only appeared after the Flutter extension was installed.
**Errors and troubleshooting:**
- I mistyped a command (cs instead of cd), and PowerShell returned CommandNotFoundException. I corrected it and moved into the project folder.
- Running flutter run gave "No supported devices connected." It listed Windows, Chrome, and Edge as available but not supported by the project. I fixed this by running flutter create . to add the missing platform folders, then ran flutter run -d chrome.
**What I learned:**
I learned that a Flutter project must have platform support for the device it runs on, and that flutter run -d <device> lets me choose the target. I also learned the project structure, that lib/main.dart is the entry point, and that runApp() launches the widget tree (MaterialApp, Scaffold, Center, Text).
**Best practices:**
- Run flutter doctor before starting to catch setup problems.
- Use clear, consistent project and folder names.
- Read error messages carefully, since they often contain the fix.
- Check the available devices before running.
- Commit to GitHub regularly with clear commit messages.