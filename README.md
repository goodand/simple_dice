# DiceRoller

Simple SwiftUI iOS app that rolls a six-sided die and displays the random value.

## Open

```sh
open /Users/jaehyuntak/Developer/DiceRoller/DiceRoller.xcodeproj
```

## Build

```sh
xcodebuild -project /Users/jaehyuntak/Developer/DiceRoller/DiceRoller.xcodeproj -scheme DiceRoller -destination 'generic/platform=iOS Simulator' -derivedDataPath /Users/jaehyuntak/Developer/DiceRoller/DerivedData CODE_SIGNING_ALLOWED=NO build
```

## Local Notes

- Created under `/Users/jaehyuntak/Developer/DiceRoller` because `~/Desktop` was blocked by macOS privacy permissions in this shell.
- The project targets iOS 17.0+ and builds with the installed iOS Simulator 26.4 SDK.
- `#Preview` was omitted because this shell environment could not run Xcode's preview macro plugin server under sandboxing.

