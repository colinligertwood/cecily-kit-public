#if os(macOS)
    import AppKit
    import SwiftUI

    /// The About window: the app's tile at the size of a window. The tile's colour fills it, title
    /// bar and all, with the icon's object at the right and the app's name, tagline, version and
    /// copyright at the left.
    @MainActor
    public enum AboutWindow {
        private static var window: NSWindow?

        /// Shows the window for `brand`, or brings it to the front.
        public static func show(for brand: AppBrand) {
            let shown = window ?? make(for: brand)
            window = shown
            shown.makeKeyAndOrderFront(nil)
            NSApp.activate()
        }

        private static func make(for brand: AppBrand) -> NSWindow {
            let content = NSHostingView(rootView: AboutView(brand: brand))
            content.safeAreaRegions = []
            let made = NSWindow(
                contentRect: NSRect(origin: .zero, size: AboutView.size),
                styleMask: [.titled, .closable, .fullSizeContentView],
                backing: .buffered,
                defer: false
            )
            made.title = "About \(brand.fullName)"
            made.titleVisibility = .hidden
            made.titlebarAppearsTransparent = true
            made.isMovableByWindowBackground = true
            made.isReleasedWhenClosed = false
            made.isExcludedFromWindowsMenu = true
            made.contentView = content
            made.center()
            return made
        }
    }

    /// The app menu's About command, opening `AboutWindow`.
    public struct AboutCommands: Commands {
        let brand: AppBrand

        public init(_ brand: AppBrand) {
            self.brand = brand
        }

        public var body: some Commands {
            CommandGroup(replacing: .appInfo) {
                Button("About \(brand.fullName)") { AboutWindow.show(for: brand) }
            }
        }
    }

    private struct AboutView: View {
        static let size = CGSize(width: 540, height: 340)

        let brand: AppBrand

        @Environment(\.colorScheme) private var colorScheme

        private var version: String {
            Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? ""
        }

        /// The tagline with its last three words kept together, so its last line isn't one word.
        private var tagline: String {
            let words = brand.tagline.split(separator: " ")
            let end = words.suffix(3).joined(separator: "\u{A0}")
            return (words.dropLast(3).map(String.init) + [end]).joined(separator: " ")
        }

        var body: some View {
            let colours = brand.object.colours(isDark: colorScheme == .dark)
            ZStack(alignment: .topLeading) {
                Color(hex: colours.tile)
                object
                VStack(alignment: .leading, spacing: 0) {
                    BrandName(brand: brand, size: 46)
                        .accessibilityElement(children: .ignore)
                        .accessibilityLabel(brand.fullName)
                        .accessibilityAddTraits(.isHeader)
                    Text(verbatim: tagline)
                        .font(.system(size: 15, weight: .semibold))
                        .fixedSize(horizontal: false, vertical: true)
                        .frame(maxWidth: 180, alignment: .leading)
                        .padding(.top, 10)
                    Spacer(minLength: 0)
                    Text("Version \(version)")
                        .font(.system(size: 13, weight: .semibold))
                        .textSelection(.enabled)
                    Text(verbatim: brand.copyright)
                        .font(.system(size: 11, weight: .medium))
                        .padding(.top, 4)
                }
                .foregroundStyle(Color(hex: colours.words))
                .padding(EdgeInsets(top: 50, leading: 28, bottom: 24, trailing: 0))
            }
            .frame(width: Self.size.width, height: Self.size.height)
            .clipped()
        }

        /// The house stands on the window's foot, the card runs off its side, and the pencil comes
        /// in from its corner.
        private var object: some View {
            BrandObjectImage(object: brand.object, width: placement.width)
                .padding(EdgeInsets(top: 0, leading: 0, bottom: placement.bottom, trailing: placement.trailing))
                .frame(width: Self.size.width, height: Self.size.height, alignment: .bottomTrailing)
        }

        private var placement: (width: CGFloat, trailing: CGFloat, bottom: CGFloat) {
            switch brand.object {
            case .house: (214, 36, 0)
            case .card: (320, -76, 57)
            case .pencil: (300, 0, 0)
            }
        }
    }
#endif
