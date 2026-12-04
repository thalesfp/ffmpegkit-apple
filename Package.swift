// swift-tools-version:6.0
import PackageDescription

let version = "9.0.3"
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
            checksum: "51360fbe28afa784c0bd2002356150ac28cdaceb6237e9e8b1b975472a2b0e67"
        ),
        .binaryTarget(
            name: "libavcodec",
            url: "\(releaseURL)/libavcodec.xcframework.zip",
            checksum: "f8f54d765361345a7fb8d689acd470fdcc6d365d491ed99f6686ceb49562ecc7"
        ),
        .binaryTarget(
            name: "libavdevice",
            url: "\(releaseURL)/libavdevice.xcframework.zip",
            checksum: "9aba82889aa749d184b6b8b7d35aa9390cabac32b0d72452d60eab639df0daa0"
        ),
        .binaryTarget(
            name: "libavfilter",
            url: "\(releaseURL)/libavfilter.xcframework.zip",
            checksum: "308163a0f62c967a6f5711a806e617a20b9f8b546f9f39e691a1384f2b0ed389"
        ),
        .binaryTarget(
            name: "libavformat",
            url: "\(releaseURL)/libavformat.xcframework.zip",
            checksum: "33b91b6e16ffcf3432eac77ade01d7f71910ad995ef367c8650683747cef0936"
        ),
        .binaryTarget(
            name: "libavutil",
            url: "\(releaseURL)/libavutil.xcframework.zip",
            checksum: "138089649462f004b16eec15eb5c63119af1f74adccf8b2badcbf45f154fff65"
        ),
        .binaryTarget(
            name: "libswresample",
            url: "\(releaseURL)/libswresample.xcframework.zip",
            checksum: "a2a62f420a59673efcecb6870671f8ff9678098088f78d6566e16e7dfecbd0d8"
        ),
        .binaryTarget(
            name: "libswscale",
            url: "\(releaseURL)/libswscale.xcframework.zip",
            checksum: "23a7ee7e1ae555a455585fc1157d32556fa5d35742400dbf316a9627548ef3a9"
        )
    ]
)
