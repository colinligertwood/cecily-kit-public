import CoreGraphics

/// The spacing scale every Cecily app sets its room on: the gaps between things and the room
/// around them.
public nonisolated enum Spacing {
    public static let hairline: CGFloat = 2
    public static let tight: CGFloat = 4
    public static let small: CGFloat = 8
    /// The room around a list's row.
    public static let row: CGFloat = 10
    public static let medium: CGFloat = 12
    public static let large: CGFloat = 16
    /// A window's and a sheet's margins.
    public static let wide: CGFloat = 24
}
