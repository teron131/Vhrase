// Shows Vhrase's parrot outside the Dock: the app icon's artwork as a rounded tile in the window, and a one-color template for the menu bar.

import AppKit
import SwiftUI

struct ParrotMark: View {
  static let menuBarImage: NSImage = {
    let image = artwork("ParrotMenuBar")
    image.size = NSSize(width: 18, height: 18)
    image.isTemplate = true
    image.accessibilityDescription = "Vhrase"
    return image
  }()

  private static let iconImage = artwork("VhraseAppIcon")

  /// Keeps the icon's orange tile because the white bird would disappear on the light canvas.
  var body: some View {
    Image(nsImage: Self.iconImage)
      .resizable()
      .clipShape(IconTile())
  }

  private static func artwork(_ name: String) -> NSImage {
    guard let image = Bundle.packagedSVG(name, in: "ParrotMark") else {
      preconditionFailure("The app bundle is missing \(name).svg.")
    }
    return image
  }
}

/// The SVG is a full square, as macOS masks the Dock icon itself.
private struct IconTile: Shape {
  func path(in rect: CGRect) -> Path {
    RoundedRectangle(cornerRadius: rect.width * 0.225, style: .continuous).path(in: rect)
  }
}
