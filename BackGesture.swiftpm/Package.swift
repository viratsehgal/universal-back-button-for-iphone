// swift-tools-version: 5.9
import PackageDescription
import AppleProductTypes

let package = Package(
    name: "BackGesture",
    platforms: [
        .iOS("16.0")
    ],
    products: [
        .iOSApplication(
            name: "BackGesture",
            targets: ["AppModule"],
            bundleIdentifier: "com.octolane.backgesture",
            teamIdentifier: "",
            displayVersion: "1.0",
            bundleVersion: "1",
            appIcon: .placeholder(icon: .gear),
            accentColor: .presetColor(.blue),
            supportedDeviceFamilies: [
                .phone
            ],
            supportedInterfaceOrientations: [
                .portrait
            ]
        )
    ],
    targets: [
        .executableTarget(
            name: "AppModule",
            path: "AppModule"
        )
    ]
)
