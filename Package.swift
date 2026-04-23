// swift-tools-version:5.8

// Copyright (c) 2017 WebEngage
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

import PackageDescription

let webEngageVersion = "6.21.0"
let webEngageChecksum = "3fafd07fbacc8d5baa78953f90453105c4e568b2f0fa1adee2fc352234db850f"

let weLocationVersion = "1.0.0"
let weLocationChecksum = "dedcd7640a880978b6b75676336507ead223f3669c5e6316e22653405c1487ad"

let package = Package(
    name: "webengage-loaction",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "WebEngageLocation", targets: ["WELocationWrapper"])
    ],
    targets: [
        .binaryTarget(
            name: "WebEngage",
            url: "https://we-sdk.webengage.com/ios/WebEngageCore/\(webEngageVersion)/WebEngageCore.zip",
            checksum: webEngageChecksum
        ),
        .binaryTarget(
            name: "WELocation",
            url: "https://we-sdk.webengage.com/ios/WebEngageLocation/\(weLocationVersion)/WebEngageLocation.zip",
            checksum: weLocationChecksum
        ),
        .target(
            name: "WELocationWrapper",
            dependencies: ["WebEngage", "WELocation"],
            path: "Sources/WELocationWrapper"
        )
    ]
)
