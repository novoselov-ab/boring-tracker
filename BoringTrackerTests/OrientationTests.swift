import Testing
import UIKit
@testable import BoringTracker

@Suite("Orientation")
struct OrientationTests {

    @Test("Both iPhone Duo displays rotate, whichever way up they are measured", arguments: [
        CGSize(width: 466, height: 678), CGSize(width: 678, height: 466),
        CGSize(width: 669, height: 951), CGSize(width: 951, height: 669),
    ])
    func duo(screen: CGSize) {
        #expect(Orientation.phone(screen: screen) == .allButUpsideDown)
    }

    @Test("Every other iPhone stays portrait", arguments: [
        CGSize(width: 375, height: 667), CGSize(width: 667, height: 375),
        CGSize(width: 414, height: 736), CGSize(width: 360, height: 780),
        CGSize(width: 402, height: 874), CGSize(width: 440, height: 956),
        CGSize.zero,
    ])
    func others(screen: CGSize) {
        #expect(Orientation.phone(screen: screen) == .portrait)
    }
}
