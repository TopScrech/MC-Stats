import SwiftUI
#if !os(tvOS)
import StoreKit
#endif
import MCStatsDataLayer

struct AppSettings: View {
    @Environment(\.openURL) private var openUrl
    
    private let reloadServers: () -> Void
    
    init(reloadServers: @escaping () -> Void = {}) {
        self.reloadServers = reloadServers
    }
    
    var body: some View {
        List {
            Section {
                Text("Powered by **[Bisquit.Host](https://bisquit.host)**")
                    .tint(.orange)
            }
            
            Section {
                // General Settings
                NavigationLink(value: SettingsPageDestinations.GeneralSettings) {
                    Label("General", systemImage: "gear")
                }
                
                // FAQ
                NavigationLink(value: SettingsPageDestinations.FAQ) {
                    Label("FAQ", systemImage: "exclamationmark.questionmark")
                }
#if !os(tvOS)
                // Shortcuts
                NavigationLink(value: SettingsPageDestinations.Shortcuts) {
                    Label("Shortcuts", systemImage: "link")
                }
                
                // Siri
                NavigationLink(value: SettingsPageDestinations.Siri) {
                    if #available(anyAppleOS 26, *) {
                        Label("Siri", systemImage: "siri")
                    } else {
                        Label("Siri", systemImage: "mic")
                    }
                }
#endif
                // What's New
                NavigationLink(value: SettingsPageDestinations.WhatsNew) {
                    Label("Features", systemImage: "sparkles")
                }
            }
#if !os(tvOS)
            // Leave a Review
            Section {
                Button(action: leaveAppReview) {
                    Label {
                        Text("Leave an App Review")
                    } icon: {
                        Image(systemName: "star.fill")
                            .foregroundStyle(.yellow.gradient)
                    }
                }
                .foregroundStyle(.foreground)
            } footer: {
                Text("Leave a review to help others discover the app and support its development")
            }
#endif
#if !os(tvOS)
            // Join TestFlight
            Section {
                Button(action: joinTestFlight) {
                    Label {
                        Text("Join TestFlight")
                    } icon: {
                        Image(systemName: "airplane")
                            .foregroundStyle(.blue.gradient)
                    }
                }
                .foregroundStyle(.foreground)
            } footer: {
                Text("Join the beta program to access experimental features before they’re released")
            }
            
            // GitHub
            Section {
                Button(action: openGithub) {
                    Label {
                        Text("Source Code")
                    } icon: {
                        Image(systemName: "curlybraces")
                            .foregroundStyle(.blue.gradient)
                    }
                }
                .foregroundStyle(.foreground)
            } footer: {
                Text("See the code that makes this app work, as well as file bugs and feature requests. Forked from [eclair4151's MC-Status](https://github.com/eclair4151/MC-Status-Widget-for-Minecraft)")
            }
            
            // Privacy Policy
            Section {
                PrivacyPolicyButton()
            }
#endif
        }
        .navigationTitle("Settings")
        .scrollIndicators(.never)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                NavigationLink(value: SettingsPageDestinations.Debug) {
                    Label("Debug", systemImage: "hammer.fill")
                }
                .labelStyle(.iconOnly)
            }
        }
        .navigationDestination(for: SettingsPageDestinations.self) {
            switch $0 {
            case .GeneralSettings: AppSettingsGeneral()
            case .FAQ:             FAQView(getiOSFAQs())
            case .Shortcuts:       ShortcutsGuide()
            case .Siri:            SiriGuide()
            case .WhatsNew:        ReleaseNotes(showDismissButton: false)
            case .Debug:
                List {
                    AppSettingsDebug(reloadServers: reloadServers)
                }
                .navigationTitle("Debug")
            }
        }
    }
    
    private func openGithub() {
        let url = URL(string: "https://github.com/TopScrech/MC-Stats")!
        openUrl(url)
    }
    
    private func joinTestFlight() {
        let url = URL(string: "https://testflight.apple.com/join/CCYB35PS")!
        openUrl(url)
    }
    
    private func leaveAppReview() {
#if os(tvOS) || os(macOS) || iMessage
        let url = URL(string: "https://apps.apple.com/app/6740754881?action=write-review")!
        openUrl(url)
#else
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene else {
            return
        }
        
        AppStore.requestReview(in: windowScene)
#endif
    }
}

#Preview {
    NavigationStack {
        AppSettings()
    }
    .darkSchemePreferred()
}
