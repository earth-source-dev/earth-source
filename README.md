# ArchaeoSight 2.0

## Initial set-up

**1. Download the Flutter SDK**
<br>If you don't already have the Flutter SDK installed, navigate to the following link and click on the "Download and Install SDK" button (not the button for installing with VS Code): [https://docs.flutter.dev/install](https://docs.flutter.dev/install).

**2. Extract the archive**
<br>Extract the downloaded archive to a folder of your choosing. (On Windows, it's recommended to choose the "Program Files" folder, but anywhere should work as long as you use the correct filepath to the Flutter SDK in the next step.)

**3. Add Flutter to your PATH**
<br>Follow the instructions in the following link that correspond to your operating system to add Flutter to your PATH variable: [https://docs.flutter.dev/install/add-to-path](https://docs.flutter.dev/install/add-to-path).

**4. Restart your terminal**
<br>If your terminal is currently open, you may need to restart it in order to get Flutter successfully working.

## How to run the app

**1. Clone into the repository**
<br>Open a terminal and run the following command to clone into this branch of the repository:
```bash
git clone -b readme-and-auth https://github.com/ncarlisle-dev/earth-source.git
```

**2. Navigate to the src directory within the repository**
```bash
cd earth-source/src
```

**3. Run the app**
```bash
flutter run
```

**4. Select the device to run the app on**
<br>Choose your operating system from the list of options displayed in the terminal.

**5. Once the app starts running, click the login button to enter the app.**

<mark>Important Note: As authentication hasn't been implemented for this app yet, the login button doesn't do
anything at the moment. Users will **not** be authenticated, and consequently the same projects, data files,
etc. will be visible to all users testing the app.</mark>

**6. Navigate to the help page for instructions on how to use the app.**
