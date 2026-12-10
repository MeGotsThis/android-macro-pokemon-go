# Auto GBL Setup for the Android Macro

This macro automates the setup and completion of Pokémon GO Battle League matches. It can select a league or cup, choose a saved battle party, wait for matchmaking, and either let you play, auto-tap, or quit the battle. It does not play the battle intelligently.

## Contents

- [Auto GBL Setup for the Android Macro](#auto-gbl-setup-for-the-android-macro)
	- [Contents](#contents)
	- [What you need](#what-you-need)
	- [Compatibility](#compatibility)
	- [Installing/updating the macro](#installingupdating-the-macro)
	- [In-game setup](#in-game-setup)
	- [Macro settings](#macro-settings)
		- [Play mode details](#play-mode-details)
	- [What the macro handles automatically](#what-the-macro-handles-automatically)
	- [Important limitations](#important-limitations)
	- [Other questions](#other-questions)
		- [Can I play manually while using the macro?](#can-i-play-manually-while-using-the-macro)
		- [Why did the macro stop immediately?](#why-did-the-macro-stop-immediately)
		- [Why was the wrong team selected?](#why-was-the-wrong-team-selected)
		- [Can this run on tablets or foldable phones?](#can-this-run-on-tablets-or-foldable-phones)
		- [Where do I report a problem?](#where-do-i-report-a-problem)
	- [Example](#example)

## What you need

| Requirement | Details |
| --- | --- |
| [Android Macro](https://androidmacro.com/) | Installed and working |
| Android Macro Pro | Purchased |
| Pokémon GO | Installed and logged in |
| Battle League access | Trainer Level 10+ |

## Compatibility

| Component | Supported versions/devices |
| --- | --- |
| Pokémon GO | 0.420.0+ |
| Android Macro | 1.0.0.36+ |
| Android version | Android 15+ |
| Phone type | Slab phones (non-foldable), including Samsung Galaxy S-series/A-series and Pixel phones |

Other phones may be compatible if they have a similar form factor. Android 14 and older may need additional tweaks; instructions will be added in the future.

## Installing/updating the macro

> [!TIP]
> Importing a newer file replaces the existing version of the macro.

1. [Download](https://github.com/MeGotsThis/android-macro-pokemon-go/releases) the macro.
2. Open Android Macro.

   [<img src="../Screenshots/1-AndroidMacro.png" alt="Android Macro" width="90" height="200">](../Screenshots/1-AndroidMacro.png)
3. Click the + button on the bottom right.

   [<img src="../Screenshots/2-ImportLocalMacro.png" alt="Import Macro" width="90" height="200">](../Screenshots/2-ImportLocalMacro.png)
4. Select **Local Import**.
5. Select the file.

## In-game setup

Before starting the macro, prepare your game like this:

1. Open Pokémon GO.
2. Go to Battle menu.
3. Select **Battle** and advance to the league selection screen.

   [<img src="Screenshots/1-BattleMenu.png" alt="Battle Menu" width="90" height="200">](Screenshots/1-BattleMenu.png)

   [<img src="Screenshots/2-LeagueSelection.png" alt="League Selection" width="90" height="200">](Screenshots/2-LeagueSelection.png)
4. Load the macro by pressing the green play button.
   - To switch macros, press the toggle button on the right side of the macro.

   [<img src="Screenshots/3-AndroidMacro.png" alt="Android Macro" width="90" height="200">](Screenshots/3-AndroidMacro.png)
5. Run the macro with **Play Script**.
   - This must be done from the league selection

   [<img src="Screenshots/4-LoadedMacro.png" alt="Macro Load" width="90" height="200">](Screenshots/4-LoadedMacro.png)

   [<img src="Screenshots/5-RunMacro.png" alt="Run Macro" width="90" height="200">](Screenshots/5-RunMacro.png)
6. Fill in the settings. This only needs to be done once unless you want to change them. The macro remembers the settings for future runs.

   [<img src="Screenshots/6-MacroDialog.png" alt="Run Macro" width="90" height="200">](Screenshots/6-MacroDialog.png)

## Macro settings

When the macro starts, it opens a small dialog with these settings:

| Setting | What it does |
| --- | --- |
| **Choose Your League** | Lets you select the first/second/third available row, Great/Ultra/Master League, a custom cup, or provide a touch target. |
| **Custom League Name** | Searches for a custom cup name when using **Custom League/Cup**. |
| **League/Cup Touch Target** | Opens the selected league/cup when you choose **Pick Touch Target** and tap the desired position on the screen. |
| **Team Title** | Selects the saved battle party to use. Leave empty to use the first available party. |
| **Number of Battles** | Selects how many battles the macro runs, from 1 to 5. The macro stops early if no more battles are available in the set. |
| **Play Mode** | Controls whether the macro waits, auto-quits, auto-taps, or taps for a fixed amount of time before quitting. |
| **Battle Duration** | When **Tap X seconds & Quit** is selected, this is the number of seconds to tap before surrendering. Leave blank to use the default of 30 seconds. |

### Play mode details

| Mode | Behavior |
| --- | --- |
| **Idle/Manual Play** | Does not tap automatically; lets you play manually. |
| **Auto Quit** | Surrenders at the first valid surrender opportunity. |
| **Auto Tap** | Taps the center of the battle screen until the battle completes. |
| **Tap X seconds & Quit** | Taps for X seconds, then surrenders. |

## What the macro handles automatically

This script includes logic for common GBL states, including:

- selecting an available league or cup
- selecting a saved battle party
- waiting for matchmaking and the battle to load
- manual, auto-tap, and auto-quit play modes
- surrender confirmation when quitting
- moving to the next battle in the set
- closing the final battle summary
- stopping when the set ends or an unexpected screen is detected

## Important limitations

- This is not a competitive battle bot. **Auto Tap** only taps the center of the battle screen; it does not use shields, swaps, or charged attacks intelligently.
- The macro may not automatically recover from every matchmaking error or unexpected dialog.
- Start the macro from the league selection screen.

## Other questions

### Can I play manually while using the macro?

Yes. Select **Idle/Manual Play**. The macro waits for the battle and then monitors it until it is complete.

### Why did the macro stop immediately?

The macro may have been started from a screen other than the league selection screen, or the selected league may not be available. Return to the league selection screen and try again.

### Why was the wrong team selected?

Enter the saved party name in **Team Title**. The party name matches any part of the input, and that team is used. For example, if the input is "Test" and the team name is "Running Test", it counts as a match. If the field is empty, the macro uses the first available party.

### Can this run on tablets or foldable phones?

The macro is designed for slab phones. Tablets and foldable phones may scale the Pokémon GO interface differently and are not currently guaranteed to work.

### Where do I report a problem?

Submit an issue [here](https://github.com/MeGotsThis/android-macro-pokemon-go/issues/new). Include your phone model, Android version, Pokémon GO version, selected settings, and screenshots of the screen where the macro stopped.

## Example

**Auto quit - 4 battles**
