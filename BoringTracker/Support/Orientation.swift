import UIKit

/// Landscape for iPhone Duo and for no other iPhone. Info.plist can only tell
/// iPhone from iPad, so the phone's half of the answer is given at runtime.
final class OrientationDelegate: NSObject, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        supportedInterfaceOrientationsFor window: UIWindow?
    ) -> UIInterfaceOrientationMask {
        if UIDevice.current.userInterfaceIdiom == .pad { return .all }
        let scene = window?.windowScene
            ?? application.connectedScenes.lazy.compactMap { $0 as? UIWindowScene }.first
        guard let scene else { return .portrait }
        return Orientation.phone(screen: scene.screen.bounds.size)
    }
}

enum Orientation {
    /// Told by the screen's shape, because there is no public "is this a Duo"
    /// to ask. Duo's displays are reported at 466 × 678 and 669 × 951, both
    /// about 0.7 short side to long; the squarest other iPhone, the SE, is 0.56.
    static func phone(screen: CGSize) -> UIInterfaceOrientationMask {
        let long = max(screen.width, screen.height)
        guard long > 0 else { return .portrait }
        let isDuo = min(screen.width, screen.height) / long > 0.63
        return isDuo ? .allButUpsideDown : .portrait
    }
}
