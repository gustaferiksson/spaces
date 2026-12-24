import AppIntents
import SwiftUI
import WidgetKit

@main
struct SpacesControlBundle: WidgetBundle {
  var body: some Widget {
    SpaceSwitchingToggle()
    WindowSnappingToggle()
  }
}

struct GroupValueProvider: ControlValueProvider {
  let key: String

  var previewValue: Bool { true }

  func currentValue() async throws -> Bool {
    UserDefaults(suiteName: SpacesDefaults.suiteName)?.object(forKey: key) as? Bool ?? true
  }
}

struct SpaceSwitchingToggle: ControlWidget {
  var body: some ControlWidgetConfiguration {
    StaticControlConfiguration(kind: "dev.gustaf.Spaces.spaceSwitching", provider: GroupValueProvider(key: SpacesDefaults.spaceSwitchingKey)) { isOn in
      ControlWidgetToggle("Instant Space Switching", isOn: isOn, action: SetSpaceSwitchingIntent()) { isOn in
        Label(isOn ? "On" : "Off", systemImage: "rectangle.split.3x1.fill")
      }
    }
    .displayName("Instant Space Switching")
    .description("Switch Spaces with a shortcut, without the slide animation.")
  }
}

struct WindowSnappingToggle: ControlWidget {
  var body: some ControlWidgetConfiguration {
    StaticControlConfiguration(kind: "dev.gustaf.Spaces.windowSnapping", provider: GroupValueProvider(key: SpacesDefaults.windowSnappingKey)) { isOn in
      ControlWidgetToggle("Window Snapping", isOn: isOn, action: SetWindowSnappingIntent()) { isOn in
        Label(isOn ? "On" : "Off", systemImage: "rectangle.lefthalf.inset.filled")
      }
    }
    .displayName("Window Snapping")
    .description("Move windows with shortcuts and by dragging them to a screen edge.")
  }
}
