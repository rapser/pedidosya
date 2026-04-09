import SwiftUI

enum AppFonts {
    static func largeTitle() -> Font { .largeTitle.bold() }
    static func title()      -> Font { .title.bold() }
    static func title2()     -> Font { .title2.bold() }
    static func title3()     -> Font { .title3.weight(.semibold) }
    static func bodyLarge()  -> Font { .body }
    static func bodyMedium() -> Font { .callout }
    static func bodySmall()  -> Font { .subheadline }
    static func caption()    -> Font { .caption }
    static func caption2()   -> Font { .caption2 }
    static func button()     -> Font { .headline }
}
