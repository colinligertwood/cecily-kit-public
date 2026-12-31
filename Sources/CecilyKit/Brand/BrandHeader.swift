import CoreText
import SwiftUI

#if os(macOS)
    import AppKit
#endif

/// The brand's header, as the welcome screen shows it: the app's icon, then its full name on two
/// lines in Archivo Black. `details` go under the name, beside the icon.
public struct BrandHeader<Details: View>: View {
    let brand: AppBrand
    /// A line just under the name.
    var subtitle: String?
    let details: Details

    public init(_ brand: AppBrand, subtitle: String? = nil, @ViewBuilder details: () -> Details) {
        self.brand = brand
        self.subtitle = subtitle
        self.details = details()
    }

    public var body: some View {
        HStack(alignment: .center, spacing: 20) {
            AppIconImage()
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 12) {
                VStack(alignment: .leading, spacing: 6) {
                    BrandName(brand: brand, size: 36)
                    if let subtitle {
                        Text(subtitle)
                            .font(.system(size: 13, weight: .semibold))
                    }
                }
                .accessibilityElement(children: .ignore)
                .accessibilityLabel([brand.fullName, subtitle].compactMap { $0 }.joined(separator: ", "))
                details
            }
        }
    }
}

/// An app's full name in Archivo Black: Cecily, then the app's own name under it.
struct BrandName: View {
    let brand: AppBrand
    let size: CGFloat

    var body: some View {
        // The typeface sets its lines 1.09 apart; the brand sets them 1.0.
        VStack(alignment: .leading, spacing: -size * 0.088) {
            Text(verbatim: "Cecily")
            Text(verbatim: brand.name)
        }
        .font(BrandType.archivoBlack(size))
        .tracking(-size * 0.018)
        .lineLimit(1)
        .fixedSize()
    }
}

/// The app's icon, 96 points square, as the system draws it: on the Mac the app's own icon, whose
/// tile is drawn inside a margin, so it's drawn larger, with the margin outside the 96 points; on
/// iPhone and iPad the image named BrandIcon in the app's assets.
struct AppIconImage: View {
    var body: some View {
        #if os(macOS)
            Image(nsImage: NSApplication.shared.applicationIconImage)
                .resizable()
                .interpolation(.high)
                .frame(width: 120, height: 120)
                .padding(-12)
        #else
            Image("BrandIcon")
                .resizable()
                .interpolation(.high)
                .frame(width: 96, height: 96)
        #endif
    }
}

extension BrandHeader where Details == EmptyView {
    public init(_ brand: AppBrand, subtitle: String? = nil) {
        self.init(brand, subtitle: subtitle) { EmptyView() }
    }
}

/// The brand's typeface, Archivo Black, for Cecily's name and the apps' names. Other text is in
/// the system font.
public enum BrandType {
    /// Adds the font to this process the first time it's used; it comes in this package.
    private static let isRegistered: Bool = {
        guard let file = Bundle.module.url(forResource: postScriptName, withExtension: "ttf") else { return false }
        return CTFontManagerRegisterFontsForURL(file as CFURL, .process, nil)
    }()

    nonisolated static let postScriptName = "ArchivoBlack-Regular"

    /// Archivo Black at `size` points, fixed, or the system's heaviest font if it can't be loaded.
    public static func archivoBlack(_ size: CGFloat) -> Font {
        isRegistered ? .custom(postScriptName, fixedSize: size) : .system(size: size, weight: .black)
    }
}
