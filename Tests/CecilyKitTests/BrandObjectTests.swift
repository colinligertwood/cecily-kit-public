import CoreText
import Foundation
import Testing

@testable import CecilyKit

/// The objects' colours stay readable, light and dark, and the brand's font is in the package.
@MainActor
struct BrandObjectTests {
    @Test(arguments: BrandObject.allCases, [false, true])
    func theColoursAreFarEnoughApart(object: BrandObject, isDark: Bool) {
        let colours = object.colours(isDark: isDark)
        #expect(contrast(colours.words, colours.tile) >= 4.5)
        #expect(contrast(colours.object, colours.tile) >= 3)
        #expect(contrast(colours.pale, colours.object) >= 3)
    }

    @Test func aBrandIsNamedAfterCecily() {
        let brand = AppBrand(name: "Cards", tagline: "Always square with the bank.", object: .card)
        #expect(brand.fullName == "Cecily Cards")
    }

    @Test func theFontIsInThePackage() throws {
        let file = try #require(Bundle.module.url(forResource: BrandType.postScriptName, withExtension: "ttf"))
        let fonts = CTFontManagerCreateFontDescriptorsFromURL(file as CFURL) as? [CTFontDescriptor]
        let name = fonts?.first.flatMap { CTFontDescriptorCopyAttribute($0, kCTFontNameAttribute) as? String }
        #expect(name == BrandType.postScriptName)
    }

    private func contrast(_ one: UInt32, _ other: UInt32) -> Double {
        let (dark, light) = (min(luminance(one), luminance(other)), max(luminance(one), luminance(other)))
        return (light + 0.05) / (dark + 0.05)
    }

    private func luminance(_ hex: UInt32) -> Double {
        let parts = [16, 8, 0].map { shift -> Double in
            let part = Double((hex >> UInt32(shift)) & 0xFF) / 255
            return part <= 0.04045 ? part / 12.92 : pow((part + 0.055) / 1.055, 2.4)
        }
        return 0.2126 * parts[0] + 0.7152 * parts[1] + 0.0722 * parts[2]
    }
}
