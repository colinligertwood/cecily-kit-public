import SwiftUI

/// The object on an app's icon: a house for Budget, a card for Cards, a pencil for Tasks. Each is
/// one flat shape with one pale detail, and has its own colours.
nonisolated public enum BrandObject: Sendable, CaseIterable {
    case house, card, pencil

    public func colours(isDark: Bool) -> BrandPalette {
        switch (self, isDark) {
        case (.house, false): BrandPalette(tile: 0x5CCB9E, object: 0x014D36, pale: 0xC0F4DA, isDark: false)
        case (.house, true): BrandPalette(tile: 0x111714, object: 0x068460, pale: 0xB1F0D3, isDark: true)
        case (.card, false): BrandPalette(tile: 0x6AC2F3, object: 0x073B9F, pale: 0xD5EEFF, isDark: false)
        case (.card, true): BrandPalette(tile: 0x12151B, object: 0x2C6DED, pale: 0xC1E7FE, isDark: true)
        case (.pencil, false): BrandPalette(tile: 0xE7B019, object: 0x7B2601, pale: 0xFFE8BC, isDark: false)
        case (.pencil, true): BrandPalette(tile: 0x1B1411, object: 0xC74C18, pale: 0xFEE09F, isDark: true)
        }
    }

    /// The box the object is drawn in, on the icon's 1024 grid. The pencil's barrel goes on past
    /// it, so the pencil always leaves by the edge of whatever it's on.
    var bounds: CGRect {
        switch self {
        case .house: CGRect(x: 128, y: 88, width: 768, height: 808)
        case .card: CGRect(x: 88, y: 212, width: 848, height: 600)
        case .pencil: CGRect(x: 0, y: 0, width: 1024, height: 1024)
        }
    }

    var shape: Path {
        Path { path in
            switch self {
            case .house:
                path.addPolygon([(512, 88), (896, 472), (896, 896), (128, 896), (128, 472)])
            case .card:
                path.addRoundedRect(in: bounds, cornerSize: CGSize(width: 72, height: 72), style: .circular)
            case .pencil:
                path.addPolygon([(303, 402), (2303, -1598), (2622, -1279), (622, 721)])
                path.addPolygon([(227, 609), (262, 590), (434, 762), (415, 797), (116, 908)])
            }
        }
    }

    /// The house's windows, the card's chip or the pencil's wood.
    var detail: Path {
        Path { path in
            switch self {
            case .house:
                path.addRect(CGRect(x: 234, y: 684, width: 132, height: 132))
                path.addRect(CGRect(x: 446, y: 476, width: 132, height: 340))
                path.addRect(CGRect(x: 658, y: 580, width: 132, height: 236))
            case .card:
                path.addRoundedRect(
                    in: CGRect(x: 176, y: 368, width: 264, height: 220),
                    cornerSize: CGSize(width: 36, height: 36),
                    style: .circular
                )
            case .pencil:
                path.move(to: CGPoint(x: 303, y: 402))
                path.addRelativeArc(
                    center: CGPoint(x: 354.82, y: 509.68), radius: 119.5, startAngle: .degrees(-115.7), delta: .degrees(141.4))
                path.addRelativeArc(
                    center: CGPoint(x: 514.32, y: 669.18), radius: 119.5, startAngle: .degrees(-115.7), delta: .degrees(141.4))
                path.addLine(to: CGPoint(x: 415, y: 797))
                path.addLine(to: CGPoint(x: 227, y: 609))
                path.closeSubpath()
            }
        }
    }
}

nonisolated extension Path {
    fileprivate mutating func addPolygon(_ corners: [(x: CGFloat, y: CGFloat)]) {
        addLines(corners.map { CGPoint(x: $0.x, y: $0.y) })
        closeSubpath()
    }
}

/// An app's colours, light or dark. In dark mode the tile goes near black, the object brightens in
/// its own hue, and the pale detail stays pale.
nonisolated public struct BrandPalette: Sendable {
    public let tile: UInt32
    public let object: UInt32
    public let pale: UInt32
    let isDark: Bool

    /// Words on the tile: the object's colour in light mode. In dark mode the object isn't bright
    /// enough for small type, so words are pale.
    public var words: UInt32 { isDark ? pale : object }
}

/// An object drawn flat, `width` points across.
struct BrandObjectImage: View {
    let object: BrandObject
    let width: CGFloat

    @Environment(\.colorScheme) private var colorScheme

    private var scale: CGFloat { width / object.bounds.width }

    var body: some View {
        let colours = object.colours(isDark: colorScheme == .dark)
        let place = CGAffineTransform(scaleX: scale, y: scale).translatedBy(x: -object.bounds.minX, y: -object.bounds.minY)
        ZStack {
            object.shape.applying(place).fill(Color(hex: colours.object))
            object.detail.applying(place).fill(Color(hex: colours.pale))
        }
        .frame(width: width, height: object.bounds.height * scale)
        .accessibilityHidden(true)
    }
}
