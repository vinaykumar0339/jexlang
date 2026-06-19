// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "JexlangSwift",
    products: [
        .library(
            name: "JexlangSwift",
            targets: ["JexlangSwift"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/antlr/antlr4", from: "4.13.2")
    ],
    targets: [
        .target(
            name: "ObjectiveCExceptionCatcher",
            path: "Sources/Eval/Errors/ObjectiveCExceptionCatcher",
            publicHeadersPath: "."
        ),
        .target(
            name: "JexlangSwift",
            dependencies: [
                "ObjectiveCExceptionCatcher",
                .product(name: "Antlr4", package: "antlr4")
            ],
            path: "Sources",
            exclude: [
                "Eval/Errors/ObjectiveCExceptionCatcher",
                "Grammar/JexLang.interp",
                "Grammar/JexLang.tokens",
                "Grammar/JexLangLexer.interp",
                "Grammar/JexLangLexer.tokens",
            ]
        ),
        .testTarget(
            name: "JexlangSwiftTests",
            dependencies: ["JexlangSwift"]
        ),
    ],
    swiftLanguageModes: [.v5]
)
