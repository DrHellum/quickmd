import SwiftUI

/// Settings window (⌘,): launch behavior, theme, fonts and external editor.
struct SettingsView: View {
    var body: some View {
        TabView {
            GeneralSettingsView()
                .tabItem { Label("General", systemImage: "gearshape") }
            ThemePickerView()
                .tabItem { Label("Themes", systemImage: "paintpalette") }
            FontPickerView()
                .tabItem { Label("Fonts", systemImage: "textformat") }
            ExternalEditorPickerView()
                .tabItem { Label("Editor", systemImage: "pencil") }
        }
    }
}

private struct GeneralSettingsView: View {
    @AppStorage(DocumentLaunchPreferences.defaultZoomKey) private var defaultZoom = 1.0
    @AppStorage(DocumentLaunchPreferences.openInFullScreenKey) private var openInFullScreen = false

    var body: some View {
        Form {
            Picker("Default zoom", selection: $defaultZoom) {
                ForEach(MarkdownZoom.steps, id: \.self) { scale in
                    Text("\(Int((scale * 100).rounded()))%").tag(scale)
                }
            }

            Toggle("Open document windows in full screen", isOn: $openInFullScreen)

            Text("These settings apply to newly opened document windows. Zoom changes made from the View menu remain local to the current document.")
                .font(.system(size: 11))
                .foregroundColor(.secondary)
        }
        .formStyle(.grouped)
        .frame(width: 400, height: 240)
    }
}
