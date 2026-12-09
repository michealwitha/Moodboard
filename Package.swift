// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "Moodboard",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(name: "MoodboardCore", targets: ["MoodboardCore"])
    ],
    targets: [
        .target(
            name: "MoodboardCore",
            path: "Moodboard",
            exclude: [
                "App",
                "Features/Palette/Views",
                "Shared/Design",
                "Shared/Extensions",
                "Resources"
            ]
        ),
        .testTarget(
            name: "MoodboardTests",
            dependencies: ["MoodboardCore"],
            path: "MoodboardTests"
        )
    ]
)
