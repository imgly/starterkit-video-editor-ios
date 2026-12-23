import IMGLYEditor
import IMGLYEngine
import SwiftUI

// MARK: - Starter Kit View

struct VideoEditorStarterKit: View {
  // Provide `EngineSettings` with your license and an optional userId.
  let settings = EngineSettings(
    license: secrets.licenseKey, // Use nil for evaluation mode with watermark
    userID: "<your unique user id>",
  )

  // Uncomment this property together with the configuration below to let app users switch the layout. The menu
  // stores the pick and passes it to `builder.layout(_:)`, which wins over `VideoEditorConfiguration.layout`. Its
  // stored default matches that property, so change both together.
  // @AppStorage(VideoEditorLayoutPreference.storageKey)
  // private var layoutPreference = VideoEditorLayoutPreference.sideBySide

  var body: some View {
    Editor(settings)
      .imgly.configuration {
        VideoEditorConfiguration()
        // Replace the line above with this configuration, and uncomment `layoutPreference` above, to let app users
        // switch between stacked and side by side.
        // VideoEditorConfiguration { builder in
        //   builder.layout(layoutPreference.layout)
        //   builder.navigationBar { navigationBar in
        //     navigationBar.modify { _, items in
        //       items.addBefore(id: NavigationBar.Buttons.ID.export) {
        //         VideoEditorLayoutMenu()
        //       }
        //     }
        //   }
        // }
      }
  }
}

// MARK: - Preview

#Preview {
  VideoEditorStarterKit()
}
