import SwiftUI
import AVFoundation

@main
struct SardiApp: App {
    init() {
        // Ekran kilitliyken ve uygulama alttayken ses çalmaya devam etsin.
        try? AVAudioSession.sharedInstance().setCategory(.playback)
        try? AVAudioSession.sharedInstance().setActive(true)
    }
    var body: some Scene {
        WindowGroup {
            WebView().ignoresSafeArea().background(Color.black).preferredColorScheme(.dark)
        }
    }
}
