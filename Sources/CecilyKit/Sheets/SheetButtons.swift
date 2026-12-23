import SwiftUI

/// What the button says that closes a sheet or an alert without doing what it's for. None says
/// Cancel: it's "Don't" and the confirming button's verb, so the pair reads as yes and no to one
/// thing, or Discard where it throws away what's typed.
public nonisolated enum SheetWords {
    /// The button that closes and throws away what's been typed.
    public static let discard = "Discard"

    /// The pair of the confirming button titled `confirming`: "Don't" and its verb, with the words
    /// that finish it, "Don't Move" for Move to Waiting, "Don't Take Back" for Take Back and
    /// "Don't Mark as Done" for Mark as Done.
    public static func dont(_ confirming: String) -> String {
        let words = confirming.split(separator: " ").map(String.init)
        guard let verb = words.first else { return "Don't" }
        var kept = [verb]
        if words.count > 1, particles.contains(words[1]) {
            kept.append(words[1])
        } else if words.count > 2, words[1] == "as" {
            kept += words[1...2]
        }
        return "Don't " + kept.joined(separator: " ")
    }

    /// The words that finish a verb of two words, such as Take Back.
    private static let particles: Set<String> = ["Back", "Out", "Up", "Down", "Off", "Away"]
}

/// The bar along the bottom of a sheet: a note at its leading edge, when there is one, and its
/// buttons at its trailing edge.
public struct SheetBar<Note: View, Buttons: View>: View {
    let note: Note
    let buttons: Buttons

    public init(@ViewBuilder note: () -> Note, @ViewBuilder buttons: () -> Buttons) {
        self.note = note()
        self.buttons = buttons()
    }

    public var body: some View {
        HStack(spacing: Spacing.row) {
            note
            Spacer()
            buttons
        }
    }
}

extension SheetBar where Note == EmptyView {
    public init(@ViewBuilder buttons: () -> Buttons) {
        self.init(note: { EmptyView() }, buttons: buttons)
    }
}

/// A sheet's buttons, at its bottom right: when there's something not to do, the button that
/// closes without doing it, which takes Escape, named "Don't" and the confirming button's verb
/// (`SheetWords`); then the button that does what the sheet is for, named `title`, which takes
/// Return. Their identifiers are `sheet.cancel` and `sheet.save`.
public struct SheetButtons: View {
    let title: String
    let isDisabled: Bool
    let dont: (() -> Void)?
    let confirm: () -> Void

    public init(title: String, isDisabled: Bool = false, dont: (() -> Void)? = nil, confirm: @escaping () -> Void) {
        self.title = title
        self.isDisabled = isDisabled
        self.dont = dont
        self.confirm = confirm
    }

    public var body: some View {
        SheetBar {
            if let dont {
                Button(SheetWords.dont(title), role: .cancel, action: dont)
                    .keyboardShortcut(.cancelAction)
                    .accessibilityIdentifier("sheet.cancel")
            }
            Button(title, action: confirm)
                .keyboardShortcut(.defaultAction)
                .disabled(isDisabled)
                .accessibilityIdentifier("sheet.save")
        }
    }
}
