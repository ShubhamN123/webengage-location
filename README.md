# WebEngage iOS Location SDK

WebEngage Location SDK distributed via Swift Package Manager (SPM).

## Requirements

- iOS 13.0+
- Swift 5.8+
- Xcode 14.3+

## Installation

### Swift Package Manager

Add the package dependency in Xcode:

1. Go to **File → Add Package Dependencies...**
2. Enter the repository URL:
   ```
   https://github.com/anthropics/webengage-loaction
   ```
3. Select `WebEngageLocation` from the available products.

Or add it to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/anthropics/webengage-loaction", branch: "main")
]
```

Then add the dependency to your target:

```swift
.target(
    name: "YourApp",
    dependencies: [
        .product(name: "WebEngageLocation", package: "webengage-loaction")
    ]
)
```

## License

This project is licensed under the Apache License 2.0 — see the [LICENSE](http://www.apache.org/licenses/LICENSE-2.0) for details.

Copyright (c) 2017 WebEngage
