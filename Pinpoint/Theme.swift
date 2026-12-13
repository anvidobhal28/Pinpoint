//
//  Theme.swift
//  Pinpoint
//
//  Created by Anvi Dobhal on 12/13/26.
//

import SwiftUI

enum SpaceTheme {
    // Replace "RoundedFallback" with your font's exact PostScript name (e.g., "Fredoka-Regular")
    static let customFontName: String? = "WDXLLubrifontSC-Regular"

    static let inkBackground = Color(red: 0.07, green: 0.05, blue: 0.12)
    static let surfaceCard = Color(red: 0.13, green: 0.10, blue: 0.20)
    static let surfaceElevated = Color(red: 0.17, green: 0.13, blue: 0.26)
    static let creamText = Color(red: 0.97, green: 0.95, blue: 0.92)
    static let roseSoft = Color(red: 0.96, green: 0.64, blue: 0.73)
    static let mintSoft = Color(red: 0.61, green: 0.91, blue: 0.85)
    static let butterSoft = Color(red: 0.98, green: 0.85, blue: 0.52)

    static func font(size: CGFloat, weight: Font.Weight = .regular, relativeTo style: Font.TextStyle = .body) -> Font {
        if let name = customFontName, !name.isEmpty {
            return Font.custom(name, size: size, relativeTo: style).weight(weight)
        }
        return .system(size: size, weight: weight, design: .rounded)
    }
    
    static func applySegmentedPickerFont(size: CGFloat = 14) {
        let fontName = customFontName ?? ""
        let uiFont: UIFont
        if !fontName.isEmpty, let custom = UIFont(name: fontName, size: size) {
            uiFont = custom
        } else {
            let base = UIFont.systemFont(ofSize: size, weight: .semibold)
            let roundedDesc = base.fontDescriptor.withDesign(.rounded) ?? base.fontDescriptor
            uiFont = UIFont(descriptor: roundedDesc, size: size)
        }
        let attrs: [NSAttributedString.Key: Any] = [.font: uiFont]
        UISegmentedControl.appearance().setTitleTextAttributes(attrs, for: .normal)
        UISegmentedControl.appearance().setTitleTextAttributes(attrs, for: .selected)
    }
}
