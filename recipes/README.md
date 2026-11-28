# Recipes, for the Sonim XP3

A recipe finder for the XP3's 240x320 screen, d-pad and keypad: search
for a recipe, open it, and cook from it with the servings scaled and the
ingredients and steps ticked off as you go. It only reads; nothing is
saved. The recipes are NYT Cooking's, from your own recipe server
(nytserve, from nytcook), set up on the phone with a setup file holding
its address and token; the phone never asks NYT itself.

## Build and test

```bash
JAVA_HOME=/usr/lib/jvm/java-21-openjdk ./gradlew :recipes:core:selfTest :recipes:app:assembleRelease
adb install -r recipes/android/app/build/outputs/apk/release/app-release.apk
```

## Controls

| Where | Key | Action |
| --- | --- | --- |
| Search | Typing, then OK | Search |
| Search | Down | Into the ideas or the results |
| Ideas | OK | Search for that idea |
| Results | Up / Down | Move between recipes; the last loads more |
| Results | OK | Open the recipe |
| Search | Menu | New search, Setup |
| Search | Back | From the results to the box, then leave |
| Recipe | Up / Down | Move through the photo, title, ingredients and steps |
| Recipe | Left / Right | Fewer or more servings; the amounts follow |
| Recipe | OK | Tick an ingredient or a step off, or back on |
| Recipe | Menu | Back to the recipe's servings, Clear ticks |

## Credits

Fonts: Newsreader, Libre Franklin and Zilla Slab, under the SIL Open Font
License (`OFL.txt`). Sample photos: public domain (CC0), listed in
`PHOTOS.md`.
