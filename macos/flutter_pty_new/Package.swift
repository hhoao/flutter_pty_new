// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "flutter_pty_new",
    platforms: [
        .iOS("13.0"),
        .macOS("10.15"),
    ],
    products: [
        .library(name: "flutter-pty-new", targets: ["flutter_pty_new"]),
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
    ],
    targets: [
        // The C sources are shared with the other platforms, see Sources/flutter_pty_new/flutter_pty.c
        .target(
            name: "flutter_pty_new",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ]
        ),
    ]
)
