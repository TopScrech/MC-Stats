import ScrechKit

#if canImport(SafariCover) && !iMessage
import SafariCover
#endif

struct PrivacyPolicyButton: View {
#if os(macOS) || iMessage
    @Environment(\.openURL) private var openURL
#else
    @State private var safariCover = false
#endif
    
    private let url = URL(string: "https://topscrech.dev/privacy.pdf")!
    
    var body: some View {
        Button(action: openPrivacyPolicy) {
            Label {
                Text("Privacy Policy")
            } icon: {
                Image(systemName: "doc.text")
                    .foregroundStyle(.blue.gradient)
            }
        }
        .foregroundStyle(.foreground)
#if !os(macOS) && !iMessage
        .safariCover($safariCover, url: url)
#endif
    }
    
    private func openPrivacyPolicy() {
#if os(macOS) || iMessage
        openURL(url)
#else
        safariCover = true
#endif
    }
}

#Preview {
    List {
        PrivacyPolicyButton()
    }
    .darkSchemePreferred()
}
