import SwiftUI

/// What makes each Cecily app's brand its own: its name after Cecily, its tagline and its icon's
/// object, which brings its colours. Each app makes one; the package draws it.
nonisolated public struct AppBrand: Sendable {
    /// The app's name after Cecily, such as "Cards".
    public let name: String
    /// The line under the app's name, such as "Always square with the bank."
    public let tagline: String
    /// The object on the app's icon, which the About window shows.
    public let object: BrandObject
    public let copyright: String

    public init(
        name: String,
        tagline: String,
        object: BrandObject,
        copyright: String = "© 2026 Colin Ligertwood.\nAll rights reserved."
    ) {
        self.name = name
        self.tagline = tagline
        self.object = object
        self.copyright = copyright
    }

    /// The app's full name, such as "Cecily Cards".
    public var fullName: String { "Cecily \(name)" }
}
