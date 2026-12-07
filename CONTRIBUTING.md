# Contributing

## Setup

You need Flutter 3.24 or newer.

```sh
flutter pub get
flutter test
cd example && flutter run -d chrome
```

To run the example on your phone, run `flutter create --platforms android .` (or `ios`) inside `example/` first. Don't commit the generated folders.

Import Material through `lib/src/material.dart` instead of `package:flutter/material.dart`, or `flutter analyze` will complain on newer Flutter versions.

## Picking an issue

Comment on an open issue to ask for it, and wait to be assigned before starting. If the issue asks for a proposal, post your plan as a comment first and wait for a maintainer to agree.

## Pull requests

- One issue per pull request, from a branch in your fork.
- Add or update tests in `test/` if you change how the calendar behaves.
- Run `dart format .`, `flutter analyze` and `flutter test` before pushing.

Every pull request needs screenshots of your change (before and after, if you changed existing UI), and a screen recording if it involves tapping, swiping or animation. Screenshots from a phone, emulator or browser are all fine.

A bot comments a preview link on your pull request a few minutes after you open it. It's the example app built from your branch, so check that your change shows up there.

You can use AI tools, but say which ones in the pull request, and be ready to explain your code.
