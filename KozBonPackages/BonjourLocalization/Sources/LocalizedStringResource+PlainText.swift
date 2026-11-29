//
//  LocalizedStringResource+PlainText.swift
//  BonjourLocalization
//
//  Copyright © 2016-present Kozinga. All rights reserved.
//

import Foundation

// MARK: - LocalizedStringResource + PlainText

public extension LocalizedStringResource {

    /// The localized value with its Markdown parsed out, as a plain `String`.
    ///
    /// Catalog strings may contain inline Markdown (for example the domain
    /// hint's `` `local.` ``). `Text` renders that as styling, which is what
    /// you want in a footer but not everywhere: SwiftUI's `.help(_:)` asserts
    /// "Only unstyled text can be used with help(_:)" when handed styled
    /// `Text`, and `String(localized:)` would keep the literal backticks.
    /// This parses the Markdown and keeps only the characters, so the result
    /// reads like the rendered text without any styling.
    ///
    /// ```swift
    /// .help(Strings.Guidance.serviceDomainHint.plainText)
    /// ```
    var plainText: String {
        String(AttributedString(localized: self).characters)
    }
}
