# Phone Info for Android Macro

This macro estimates the heights of the Android status bar and navigation bar by checking for color changes along the left edge of the screen. Its status-bar measurement can help configure the **Status Bar Height** setting in macros such as [Trading](../trading-pokemon/README.md) and [Auto GBL](../auto-gbl/README.md). It is a standalone utility and does not interact with Pokémon GO.

## What you need

| Requirement | Details |
| --- | --- |
| [Android Macro](https://androidmacro.com/) | Installed and working |
| Android device | The screen should show the system bars you want to measure |

## Installing/updating the macro

> [!TIP]
> Importing a newer file replaces the existing version of the macro.

1. [Download](https://github.com/MeGotsThis/android-macro-pokemon-go/releases) the macro
2. Open Android Macro
   
   [<img src="../Screenshots/1-AndroidMacro.png" alt="Android Macro" width="90" height="200">](../Screenshots/1-AndroidMacro.png)
3. Click the + button on the bottom right
   
   [<img src="../Screenshots/2-ImportLocalMacro.png" alt="Import Macro" width="90" height="200">](../Screenshots/2-ImportLocalMacro.png)
4. Select Local Import
5. Select the file

## Running the macro

1. Load the macro with **share entire screen**.
   - When trying to capture one app, Android Macro cannot capture itself.
   - Alternate apps are OK if the status bar color is different from the rest of the app.
2. Run the macro with **Play Script** on Android Macro.
   - The toolbar moves to the middle-right edge while the macro is running.
3. Read the status bar and navigation bar heights in the alert.

## How it works

The macro reads the color of each pixel at `x = 0`, from the top of the screen to the bottom. It counts to the first color change from each end and reports those distances in pixels.

## Limitations

- Detection is based on a single vertical line at the left edge; it does not read Android's system inset values.
- A transparent system bar or a screen whose edge has no clear color transition may produce an inaccurate height or show **not found**.

## Other questions

### Do I need to use this macro or can I use another method to get this value?

No. This macro exists to help people to get the status bar height easily without using any additional tools or apps.

### Why do some macros need this value?

Starting with Pokemon Go version 0.441.0, some of the UI elements are starting to scale with the status bar.