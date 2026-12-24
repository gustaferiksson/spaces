import AppIntents

// A foreground mode cannot run in an extension, so the system runs these in the app, launching it if needed.

struct SetSpaceSwitchingIntent: SetValueIntent {
  static let title: LocalizedStringResource = "Instant Space Switching"
  static let supportedModes: IntentModes = .foreground(.dynamic)

  @Parameter(title: "Enabled")
  var value: Bool

  @MainActor
  func perform() async throws -> some IntentResult {
    #if SPACES_CONTROL_EXTENSION
      throw CocoaError(.featureUnsupported)
    #else
      Engine.shared.spaceSwitchingEnabled = value
    #endif
    return .result()
  }
}

struct SetWindowSnappingIntent: SetValueIntent {
  static let title: LocalizedStringResource = "Window Snapping"
  static let supportedModes: IntentModes = .foreground(.dynamic)

  @Parameter(title: "Enabled")
  var value: Bool

  @MainActor
  func perform() async throws -> some IntentResult {
    #if SPACES_CONTROL_EXTENSION
      throw CocoaError(.featureUnsupported)
    #else
      Engine.shared.windowSnappingEnabled = value
    #endif
    return .result()
  }
}
