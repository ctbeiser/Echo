import CoreGraphics

enum DesktopLayout {
    static let preferredSize = CGSize(width: 443, height: 960)
    // Allow room below the menu item for AppKit’s popover arrow and edge insets.
    private static let popoverClearance: CGFloat = 32

    static func contentSize(visibleFrame: CGRect, anchor: CGRect) -> CGSize {
        let availableHeight = min(visibleFrame.maxY, anchor.minY) - visibleFrame.minY - popoverClearance
        return CGSize(width: preferredSize.width, height: min(preferredSize.height, max(1, availableHeight.rounded(.down))))
    }
}
