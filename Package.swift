// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ParcelBatching",
    products: [.executable(name: "parcel-batch", targets: ["ParcelBatching"])],
    targets: [
        .target(name: "ParcelCore"),
        .executableTarget(name: "ParcelBatching", dependencies: ["ParcelCore"])
    ],
    cxxLanguageStandard: .cxx17
)
