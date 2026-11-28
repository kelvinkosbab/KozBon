//
//  ExplanationSheetStyle+Backend.swift
//  BonjourUI
//
//  Copyright © 2016-present Kozinga. All rights reserved.
//

import SwiftUI
import BonjourAICore

// MARK: - ExplanationSheetStyle + Backend

public extension ExplanationSheetStyle {

    /// The explanation sheet's styling for `backend`: the title in its
    /// icon and chat colours, matching the detail screens' "Learn more"
    /// capsule, and the service type icon in KozBon blue.
    init(backend: AIBackend) {
        self.init(
            titleIcon: backend.icon,
            titleColors: AmbientMeshPalette.chatAccents(for: backend),
            titleContrastColor: backend.accentColor,
            subjectIconColor: .kozBonBlue
        )
    }
}
