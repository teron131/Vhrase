// Locates the files SwiftPM packages with the app: parrot and provider marks and the Hugging Face helper script.

import AppKit

extension Bundle {
  /// Packaged apps keep SwiftPM's resource bundle in Contents/Resources; SwiftPM executables use their generated module bundle.
  static let vhraseResources: Bundle =
    Bundle.main.resourceURL.flatMap {
      Bundle(url: $0.appendingPathComponent("Vhrase_VhraseApp.bundle"))
    } ?? .module

  static func packagedSVG(_ name: String, in folder: String) -> NSImage? {
    vhraseResources.url(forResource: name, withExtension: "svg", subdirectory: folder)
      .flatMap { NSImage(contentsOf: $0) }
  }
}
