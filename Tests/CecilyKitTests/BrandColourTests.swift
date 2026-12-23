import Testing

@testable import CecilyKit

/// The brand's colours as hex values, which any thread can read.
struct BrandColourTests {
    @Test func theBrandsColours() {
        #expect(BrandColour.inkHex(isDark: false) == 0x1A1A1A)
        #expect(BrandColour.inkHex(isDark: true) == 0xF0EDE6)
        #expect(BrandColour.rustHex(isDark: false) == 0xC0391B)
        #expect(BrandColour.rustHex(isDark: true) == 0xE0603C)
    }
}
