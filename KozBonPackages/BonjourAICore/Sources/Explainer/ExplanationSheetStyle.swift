//
//  ExplanationSheetStyle.swift
//  BonjourAICore
//
//  Copyright © 2016-present Kozinga. All rights reserved.
//

import SwiftUI

// MARK: - ExplanationSheetStyle

/// The app's colours and the selected assistant's styling for
/// ``ServiceExplanationSheet``: its "Learn more" title and the
/// subject icon in the header.
///
/// The design system lives in `BonjourUI`, which this module can't
/// import, so the app injects it through `\.explanationSheetStyle`.
/// Without one the sheet falls back to a plain navigation title and
/// a secondary-coloured icon.
public struct ExplanationSheetStyle: Sendable {

    /// The assistant's icon, shown before the title.
    public var titleIcon: Image

    /// The title's gradient stops, leading to trailing.
    public var titleColors: [Color]

    /// The title's solid colour under Increase Contrast, used instead
    /// of the gradient.
    public var titleContrastColor: Color

    /// The colour of the service type icon in the header.
    public var subjectIconColor: Color

    public init(
        titleIcon: Image,
        titleColors: [Color],
        titleContrastColor: Color,
        subjectIconColor: Color
    ) {
        self.titleIcon = titleIcon
        self.titleColors = titleColors
        self.titleContrastColor = titleContrastColor
        self.subjectIconColor = subjectIconColor
    }
}

public extension EnvironmentValues {

    /// The styling for ``ServiceExplanationSheet``, or `nil` for the
    /// plain fallback.
    @Entry var explanationSheetStyle: ExplanationSheetStyle?
}
