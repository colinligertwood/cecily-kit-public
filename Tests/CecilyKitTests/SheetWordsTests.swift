import Testing

@testable import CecilyKit

/// The button that doesn't do what a sheet or an alert is for, named from the one that does.
struct SheetWordsTests {
    @Test(arguments: [
        ("Move to Waiting", "Don't Move"), ("Move 3 Items to the Trash", "Don't Move"), ("Empty Trash", "Don't Empty"),
        ("Replace Everything", "Don't Replace"), ("Delete Area", "Don't Delete"), ("Add to Inbox", "Don't Add"), ("Activate", "Don't Activate"),
        ("Schedule for Today", "Don't Schedule"), ("File in Tasks", "Don't File"), ("Take Back", "Don't Take Back"),
        ("Put Back", "Don't Put Back"), ("Mark as Done", "Don't Mark as Done"), ("Move To", "Don't Move"),
    ])
    func dontAndTheVerb(confirming: String, dont: String) {
        #expect(SheetWords.dont(confirming) == dont)
    }
}
