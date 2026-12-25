// swift-tools-version:6.0
import PackageDescription

let version = "9.0.3-2"
let releaseURL = "https://github.com/thalesfp/ffmpegkit-apple/releases/download/\(version)"

let package = Package(
    name: "FFmpegKit",
    platforms: [.iOS(.v18), .macOS(.v15), .tvOS(.v18)],
    products: [
        .library(name: "FFmpegKit", targets: ["ffmpegkit", "libavcodec", "libavdevice", "libavfilter", "libavformat", "libavutil", "libswresample", "libswscale"])
    ],
    targets: [
        .binaryTarget(
            name: "ffmpegkit",
            url: "\(releaseURL)/ffmpegkit.xcframework.zip",
            checksum: "e6dd0e2e166dd291dc9feccaa968fd6bddf995f4a10052f87b445a186add648e"
        ),
        .binaryTarget(
            name: "libavcodec",
            url: "\(releaseURL)/libavcodec.xcframework.zip",
            checksum: "8141babf6ca9f252b4ba9aa6c7350e2f965216635d945f999ede5737c41568ac"
        ),
        .binaryTarget(
            name: "libavdevice",
            url: "\(releaseURL)/libavdevice.xcframework.zip",
            checksum: "fbec21f4af79ec05f642d9ac06c90faeae67609b7d0dbaad6d2aa40afe564791"
        ),
        .binaryTarget(
            name: "libavfilter",
            url: "\(releaseURL)/libavfilter.xcframework.zip",
            checksum: "8fd8e47a7b5ee2b4ea4a602bac08c2b2f9d2159a9a6778e058417f7f45e33a3a"
        ),
        .binaryTarget(
            name: "libavformat",
            url: "\(releaseURL)/libavformat.xcframework.zip",
            checksum: "4523025f9512dbce5e49311915fbd18903f6dfef30506740359f19738aaf8b98"
        ),
        .binaryTarget(
            name: "libavutil",
            url: "\(releaseURL)/libavutil.xcframework.zip",
            checksum: "abc8d78702cbd0a941253a0e2a52221dc4460fa87a23a72fbd3c91d6b66bf49d"
        ),
        .binaryTarget(
            name: "libswresample",
            url: "\(releaseURL)/libswresample.xcframework.zip",
            checksum: "7b57ca6c17c8cc5b29beb16cedb4e4f36ee9b85052eeb11efbd46fdf2ea93b2e"
        ),
        .binaryTarget(
            name: "libswscale",
            url: "\(releaseURL)/libswscale.xcframework.zip",
            checksum: "7219a7288a186df3f5b340f86912bf24d554649994887517bc97f3cb5fa6d9b1"
        )
    ]
)
