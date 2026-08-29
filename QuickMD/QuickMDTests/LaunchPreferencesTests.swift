import XCTest

final class LaunchPreferencesTests: XCTestCase {

    func testMissingDefaultsUseExistingLaunchBehavior() throws {
        let suite = "pl.falami.studio.QuickMD.LaunchPreferencesTests.\(UUID().uuidString)"
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }

        XCTAssertEqual(
            DocumentLaunchPreferences.fromUserDefaults(defaults),
            DocumentLaunchPreferences(defaultZoom: 1.0, openInFullScreen: false)
        )
    }

    func testDefaultsRoundTripConfiguredPresentation() throws {
        let suite = "pl.falami.studio.QuickMD.LaunchPreferencesTests.\(UUID().uuidString)"
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }

        defaults.set(1.2, forKey: DocumentLaunchPreferences.defaultZoomKey)
        defaults.set(true, forKey: DocumentLaunchPreferences.openInFullScreenKey)

        XCTAssertEqual(
            DocumentLaunchPreferences.fromUserDefaults(defaults),
            DocumentLaunchPreferences(defaultZoom: 1.2, openInFullScreen: true)
        )
    }

    func testUnsupportedZoomSnapsToNearestAvailableStep() {
        XCTAssertEqual(DocumentLaunchPreferences(defaultZoom: 1.19).defaultZoom, 1.2)
    }

    func testInvalidStoredZoomFallsBackToActualSize() {
        XCTAssertEqual(DocumentLaunchPreferences(defaultZoom: .nan).defaultZoom, 1.0)
    }

    func testZoomLadderIncludesOneHundredTwentyPercent() {
        XCTAssertTrue(MarkdownZoom.steps.contains(1.2))
        XCTAssertEqual(MarkdownZoom.bigger.applied(to: 1.1), 1.2)
        XCTAssertEqual(MarkdownZoom.smaller.applied(to: 1.25), 1.2)
    }
}
