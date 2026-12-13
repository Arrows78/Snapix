import SwiftUI

/// Design tokens ("Design" is short for design system): the radii, type, spacing and secondary colours the SwiftUI views share, so a view
/// asks for a role (a row, a caption, a hint) and not for a number. Each token holds the value the views already used.
enum Design {
    // MARK: Radius scale: chip < row < tile < card

    /// Small chips and key caps.
    static let chipRadius: CGFloat = 6
    /// Rows, fields and hovered controls.
    static let rowRadius: CGFloat = 8
    /// Tiles and the cards of Settings.
    static let tileRadius: CGFloat = 10
    /// Large surfaces.
    static let cardRadius: CGFloat = 12

    // MARK: Type scale

    /// Fine print.
    static let caption = Font.system(size: 10)
    /// Secondary lines and captions of a row.
    static let label = Font.system(size: 11)
    /// Running text.
    static let body = Font.system(size: 12)
    /// Row titles and buttons.
    static let title = Font.system(size: 13)
    static let labelMedium = Font.system(size: 11, weight: .medium)
    static let labelStrong = Font.system(size: 11, weight: .semibold)
    static let bodyMedium = Font.system(size: 12, weight: .medium)
    static let bodyStrong = Font.system(size: 12, weight: .semibold)
    static let titleStrong = Font.system(size: 13, weight: .semibold)
    /// Titles of a window or a page of the welcome tour.
    static let heading = Font.system(size: 22, weight: .bold)
    /// The big title of the welcome tour.
    static let display = Font.system(size: 26, weight: .bold)
}

extension Design {
    /// Spacing on a 4 pt grid, with a 2 pt step for hairlines. A value between two steps stays as it is where it is not repeated.
    enum Space {
        static let hairline: CGFloat = 2
        static let xs: CGFloat = 4
        static let s: CGFloat = 8
        static let m: CGFloat = 12
        static let l: CGFloat = 16
        static let xl: CGFloat = 20
        static let xxl: CGFloat = 24
        static let xxxl: CGFloat = 32
    }

    /// Secondary text: four levels of the primary colour, so it follows light and dark mode.
    enum Ink {
        /// Hints and empty states.
        static let faint = Color.primary.opacity(0.4)
        /// Captions under a title, section headers.
        static let tertiary = Color.primary.opacity(0.45)
        /// Descriptions.
        static let secondary = Color.primary.opacity(0.55)
        /// Secondary controls.
        static let strong = Color.primary.opacity(0.6)
    }

    /// Washes behind rows and cards, and the hairlines between them.
    enum Fill {
        /// The background of a card.
        static let card = Color.primary.opacity(0.05)
        /// A hovered row, a field, a divider.
        static let base = Color.primary.opacity(0.08)
    }
}
