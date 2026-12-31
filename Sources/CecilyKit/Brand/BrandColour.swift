import SwiftUI

/// The brand's ink and its secondary grey, in light and dark mode, as colours and as sRGB hex
/// values, which can be read on any thread.
public nonisolated enum BrandColour {
    public static func inkHex(isDark: Bool) -> UInt32 { isDark ? 0xFFFFFF : 0x1A1A1A }
    public static func ink(isDark: Bool) -> Color { Color(hex: inkHex(isDark: isDark)) }
    public static func secondaryHex(isDark: Bool) -> UInt32 { isDark ? 0xB4B4B4 : 0x4A4A4A }
    public static func secondary(isDark: Bool) -> Color { Color(hex: secondaryHex(isDark: isDark)) }
}

extension Color {
    /// A colour from its sRGB hex value, such as `0x1A1A1A`.
    public nonisolated init(hex: UInt32) {
        self.init(
            .sRGB,
            red: Double(hex >> 16 & 0xFF) / 255,
            green: Double(hex >> 8 & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }
}
