import SwiftUI

// MARK: - App Entry Point
@main
public struct VoltedgeApp: App {
    @StateObject private var authViewModel = AuthViewModel()
    
    public init() {
        // Configure UI styling for modern iOS
        #if canImport(UIKit)
        UIView.appearance(whenContainedInInstancesOf: [UIAlertController.self]).tintColor = .white
        #endif
    }
    
    public var body: some Scene {
        WindowGroup {
            RootContentView(authViewModel: authViewModel)
                .preferredColorScheme(.dark)
        }
    }
}

// MARK: - Root Transition View
public struct RootContentView: View {
    @ObservedObject public var authViewModel: AuthViewModel
    
    public init(authViewModel: AuthViewModel) {
        self.authViewModel = authViewModel
    }
    
    public var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            if authViewModel.isAuthenticated {
                MainTabView(authViewModel: authViewModel)
                    .transition(.asymmetric(
                        insertion: .opacity.combined(with: .scale(scale: 0.98)),
                        removal: .opacity
                    ))
            } else {
                LoginView(authViewModel: authViewModel)
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.35), value: authViewModel.isAuthenticated)
    }
}
