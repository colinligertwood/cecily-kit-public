import SwiftUI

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

/// A sheet's buttons, at its bottom right: Cancel, when there's something not to do, which closes
/// without doing it and takes Escape; then the button that does what the sheet is for, named
/// `title`, which takes Return. Their identifiers are `sheet.cancel` and `sheet.save`.
public struct SheetButtons: View {
    let title: String
    let isDisabled: Bool
    let cancel: (() -> Void)?
    let confirm: () -> Void

    public init(title: String, isDisabled: Bool = false, cancel: (() -> Void)? = nil, confirm: @escaping () -> Void) {
        self.title = title
        self.isDisabled = isDisabled
        self.cancel = cancel
        self.confirm = confirm
    }

    public var body: some View {
        SheetBar {
            if let cancel {
                Button("Cancel", role: .cancel, action: cancel)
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
