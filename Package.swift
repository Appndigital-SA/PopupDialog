// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "PopupDialog",
    platforms: [
        .iOS(.v13) // Support moderne pour iOS
    ],
    products: [
        .library(
            name: "PopupDialog",
            targets: ["PopupDialog"])
    ],
    dependencies: [
        // Dépendance externe mise à jour
        .package(url: "https://github.com/KyoheiG3/DynamicBlurView.git", .upToNextMajor(from: "5.0.0"))
    ],
    targets: [
        .target(
            name: "PopupDialog",
            dependencies: [
                .product(name: "DynamicBlurView", package: "DynamicBlurView")
            ],
            path: "Sources/PopupDialog"
        ),
        .testTarget(
            name: "PopupDialogTests",
            dependencies: ["PopupDialog"]
            // On retire la ligne 'path' ici
        )
    ]
)
