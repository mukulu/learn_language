# Japanese Role‑Play Learning App

This repository contains a **Flutter** web application designed to deliver an
immersive, role‑playing experience for beginner Japanese learners.  The
application organizes material into discrete lessons drawn from a textbook and
provides a simple interface where users can read dialogues, view related
illustrations, listen to corresponding audio, and review vocabulary or key
terms.  The project is intentionally minimal in its current form and is
intended as a foundation for future expansion.

## Features

- **Lesson‑oriented navigation** – Each lesson is listed on the home page
  allowing the user to drill down into individual model conversations.  Within
  each conversation you can view the Japanese script with furigana (readings)
  and an English translation.
- **Audio playback** – Every conversation can optionally include an audio
  recording.  A play/pause button is provided so learners can follow along
  while looking at the dialogue and pictures.
- **Illustrations** – Placeholder images are supported for character
  illustrations or scene diagrams.  You should replace the placeholder
  graphics in `assets/images/` with scans extracted from your source PDF.
- **Vocabulary lists** – After each conversation a set of vocabulary items
  appears with Japanese and English definitions.  This helps reinforce key
  words and phrases.
- **Responsive design** – The UI is responsive and works in modern desktop
  browsers.  It should also adapt well to mobile sizes since it uses standard
  Flutter widgets.
- **Extensible data format** – Lessons, conversations, and vocabulary are
  defined in a single JSON file (`assets/data/lessons_data.json`).  If you
  extract additional material from your PDF or add new recordings you only
  need to update this file and add the corresponding image or audio files.
- **Help and documentation** – A “Help” page within the app explains how to
  use the interface.  This README also explains how to build, run and
  maintain the project.

## How to use your source material

The supplied PDF and extracted text file contain model conversations, furigana
readings, English translations and vocabulary lists for each lesson.  Use the
following steps to populate this app:

1. **Extract dialogues and vocabulary** from the text file and PDF.  Each
   conversation should be represented as a list of `lines`, where each line
   holds the Japanese text with furigana and the English translation.
2. **Name your audio files** consistently (e.g. `lesson01_conversation01.mp3`) and
   place them under `assets/audio/`.  Update the `audio` field in
   `lessons_data.json` to point at the correct filename.
3. **Extract illustrations** of the dialogue scene from the PDF (the PDF reader
   service at `http://localhost:8451` can export pages as images).  Save
   cropped images to `assets/images/` and update the `image` field of the
   conversation object.
4. **Update the JSON** – Fill in the `lessons_data.json` file with the
   appropriate lesson identifiers, conversation titles, line arrays and
   vocabulary lists.

Because the `file_search` tool is disabled in this environment, the example
provided here uses placeholder lessons and audio.  You must replace them
with your own extracted content.  The structure of the JSON file is
documented inside `assets/data/lessons_data.json`.

## Building and running

1. Ensure you have [Flutter](https://docs.flutter.dev/) installed.  This
   project targets the stable channel and has been tested with Flutter 3.16.0.
2. Change into the project directory and fetch dependencies:

   ```bash
   cd japanese_learning_app
   flutter pub get
   ```

3. Run the application in Chrome:

   ```bash
   flutter run -d chrome
   ```

   When the build completes, a new tab will open in your default browser.  You
   can also run on other platforms supported by Flutter (such as Windows,
   macOS or Android) by specifying the appropriate device id.

## Code overview

The Flutter app is organized into three main layers:

- **Models** (`lib/models`) – Plain Dart classes describing the data
  structures.  They contain factory constructors to deserialize JSON.
- **Screens** (`lib/screens`) – High‑level widgets representing the various
  pages of the app (lesson list, lesson details, conversation view and help).
- **Widgets** (`lib/widgets`) – Reusable components such as the audio player and
  text with furigana.  If you extend the app with quizzes or flash cards
  later, keep those widgets in this folder.

### Further improvements

This project intentionally keeps the feature set lean so that you can
incrementally expand it.  Based on research into leading Japanese learning
applications, consider adding the following in future versions:

* **Spaced repetition review system** – build flashcards from the vocabulary
  lists and schedule them for review using an SRS algorithm.  Spaced
  repetition improves long‑term retention of new words and kanji【549970414073103†L31-L40】.
* **Short daily practice reminders** – encourage users to complete brief
  sessions every day.  Pingo AI and other apps highlight the value of
  five‑minute practice windows【549970414073103†L41-L45】.
* **Handwriting practice** – integrate a canvas for stroke order drills
  similar to Obenkyo or Skritter.  Immediate feedback on correct stroke
  order helps learners master kanji【549970414073103†L100-L103】.
* **Integrated dictionary** – allow users to tap words to view definitions.
  Apps like Midori and imiwa? provide powerful dictionary lookups【183787011677389†L192-L200】.
* **Interactive quizzes** – add fill‑in‑the‑blank grammar questions or
  multiple‑choice vocabulary tests for reinforcement【549970414073103†L149-L156】.
* **Chat with native speakers** – incorporate a chat feature or link to
  exchange communities like HelloTalk so learners can practice real
  conversations【183787011677389†L272-L281】.
* **Video and anime integration** – mimic Umi by embedding video clips with
  subtitles and vocabulary breakdowns【183787011677389†L314-L321】.

The project’s modular architecture and JSON‑based data format should make
extensions straightforward.  Contributions are welcome!
