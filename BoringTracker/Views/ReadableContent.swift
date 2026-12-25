import SwiftUI

extension View {
    func readableContent() -> some View {
        modifier(ReadableContent())
    }
}

private struct ReadableContent: ViewModifier {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    /// **Only a colour depends on the size class, never the view's structure.**
    /// An iPhone Duo changes class every time it is opened or closed, and an
    /// `if` around `content` would throw away scroll position and whatever was
    /// half typed. The cap needs no condition: below 640pt it is inert.
    func body(content: Content) -> some View {
        content
            .frame(maxWidth: 640)
            .frame(maxWidth: .infinity)
            .background(hasGutters ? Color(.systemGroupedBackground) : .clear)
    }

    /// The idiom as well as the class, because an iPad sheet can be compact.
    private var hasGutters: Bool {
        horizontalSizeClass == .regular || UIDevice.current.userInterfaceIdiom == .pad
    }
}
