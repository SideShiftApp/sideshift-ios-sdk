import XCTest
import SideShift

/// A brand's app imports `SideShift`, as in the README: the whole public API is there.
final class SideShiftImportTests: XCTestCase {
    func testThePublicAPIIsReachableThroughImportSideShift() {
        XCTAssertFalse(SideShift.handle(URL(string: "https://example.com/")!))
        XCTAssertFalse(SideShift.installId.isEmpty)
        let options = SideShift.Options(readsPasteboardOnInstall: false)
        XCTAssertFalse(options.readsPasteboardOnInstall)
        XCTAssertEqual(LinkClick(code: "c", clickId: "k").code, "c")
    }
}
