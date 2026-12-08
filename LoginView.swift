import SwiftUI

// MARK: - Ultra-Minimalist Authentication View
public struct LoginView: View {
    @ObservedObject public var authViewModel: AuthViewModel
    @FocusState private var focusedField: Field?
    
    public enum Field {
        case username
        case password
    }
    
    public init(authViewModel: AuthViewModel) {
        self.authViewModel = authViewModel
    }
    
    public var body: some View {
        ZStack {
            // Pure Black Background
            Color.black.ignoresSafeArea()
            
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 32) {
                    Spacer(minLength: 40)
                    
                    // App Branding & Monogram
                    VStack(spacing: 12) {
                        ZStack {
                            Circle()
                                .fill(VoltedgeTheme.cardElevated)
                                .frame(width: 76, height: 76)
                                .overlay(
                                    Circle()
                                        .stroke(Color.white, lineWidth: 1.5)
                                )
                                .shadow(color: Color.white.opacity(0.15), radius: 16)
                            
                            Image(systemName: "bolt.fill")
                                .font(.system(size: 34, weight: .bold))
                                .foregroundColor(.white)
                        }
                        
                        Text("VOLTEDGE")
                            .font(.system(size: 32, weight: .black, design: .default))
                            .foregroundColor(.white)
                            .tracking(3.5)
                        
                        Text("BATTERY MONITORING SYSTEM")
                            .font(.system(size: 10, weight: .bold, design: .monospaced))
                            .foregroundColor(VoltedgeTheme.textSecondary)
                            .tracking(2.0)
                    }
                    .padding(.top, 20)
                    
                    // Login Card Form
                    VStack(spacing: 20) {
                        // Username Field
                        VStack(alignment: .leading, spacing: 8) {
                            Text("USERNAME")
                                .font(.system(size: 10, weight: .bold, design: .monospaced))
                                .foregroundColor(VoltedgeTheme.textMuted)
                                .tracking(1.0)
                            
                            HStack {
                                Image(systemName: "person")
                                    .foregroundColor(focusedField == .username ? .white : VoltedgeTheme.textMuted)
                                    .frame(width: 20)
                                
                                TextField("Enter username", text: $authViewModel.username)
                                    .focused($focusedField, equals: .username)
                                    .autocapitalization(.none)
                                    .disableAutocorrection(true)
                                    .foregroundColor(.white)
                                    .font(.system(size: 15))
                                
                                if !authViewModel.username.isEmpty {
                                    Button(action: { authViewModel.username = "" }) {
                                        Image(systemName: "xmark.circle.fill")
                                            .foregroundColor(VoltedgeTheme.textMuted)
                                    }
                                }
                            }
                            .padding(.horizontal, 14)
                            .padding(.vertical, 14)
                            .background(VoltedgeTheme.cardBackground)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .stroke(focusedField == .username ? Color.white : VoltedgeTheme.border, lineWidth: 1)
                            )
                        }
                        
                        // Password Field
                        VStack(alignment: .leading, spacing: 8) {
                            Text("PASSWORD")
                                .font(.system(size: 10, weight: .bold, design: .monospaced))
                                .foregroundColor(VoltedgeTheme.textMuted)
                                .tracking(1.0)
                            
                            HStack {
                                Image(systemName: "lock")
                                    .foregroundColor(focusedField == .password ? .white : VoltedgeTheme.textMuted)
                                    .frame(width: 20)
                                
                                if authViewModel.isPasswordVisible {
                                    TextField("Enter password", text: $authViewModel.password)
                                        .focused($focusedField, equals: .password)
                                        .autocapitalization(.none)
                                        .disableAutocorrection(true)
                                        .foregroundColor(.white)
                                        .font(.system(size: 15))
                                } else {
                                    SecureField("Enter password", text: $authViewModel.password)
                                        .focused($focusedField, equals: .password)
                                        .autocapitalization(.none)
                                        .disableAutocorrection(true)
                                        .foregroundColor(.white)
                                        .font(.system(size: 15))
                                }
                                
                                Button(action: {
                                    authViewModel.isPasswordVisible.toggle()
                                }) {
                                    Image(systemName: authViewModel.isPasswordVisible ? "eye.slash" : "eye")
                                        .foregroundColor(VoltedgeTheme.textMuted)
                                }
                            }
                            .padding(.horizontal, 14)
                            .padding(.vertical, 14)
                            .background(VoltedgeTheme.cardBackground)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .stroke(focusedField == .password ? Color.white : VoltedgeTheme.border, lineWidth: 1)
                            )
                        }
                        
                        // Inline Error Message
                        if let error = authViewModel.errorMessage {
                            HStack(spacing: 8) {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .font(.system(size: 12))
                                    .foregroundColor(VoltedgeTheme.statusRed)
                                
                                Text(error)
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundColor(VoltedgeTheme.statusRed)
                                
                                Spacer()
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 10)
                            .background(VoltedgeTheme.statusRed.opacity(0.12))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(VoltedgeTheme.statusRed.opacity(0.3), lineWidth: 1)
                            )
                            .transition(.opacity.combined(with: .move(edge: .top)))
                        }
                        
                        // Authenticate Action Button
                        Button(action: {
                            focusedField = nil
                            authViewModel.authenticate()
                        }) {
                            HStack(spacing: 8) {
                                if authViewModel.isLoading {
                                    ProgressView()
                                        .progressViewStyle(CircularProgressViewStyle(tint: .black))
                                        .scaleEffect(0.9)
                                } else {
                                    Text("Authenticate Session")
                                        .font(.system(size: 15, weight: .bold))
                                    Image(systemName: "arrow.right")
                                        .font(.system(size: 13, weight: .bold))
                                }
                            }
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(Color.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        }
                        .disabled(authViewModel.isLoading)
                        
                        // Quick-Fill Default Test Credentials (Girish / Girish7890@A)
                        Button(action: {
                            authViewModel.populateDefaultCredentials()
                        }) {
                            HStack(spacing: 6) {
                                Image(systemName: "key.fill")
                                    .font(.system(size: 11))
                                Text("Auto-fill Test Credentials (Girish)")
                                    .font(.system(size: 12, weight: .medium, design: .monospaced))
                            }
                            .foregroundColor(VoltedgeTheme.textSecondary)
                            .padding(.vertical, 8)
                        }
                    }
                    .padding(24)
                    .voltedgeCard()
                    
                    // Credentials Hint Footnote
                    VStack(spacing: 4) {
                        Text("Default Sandbox Credentials:")
                            .font(.system(size: 11, weight: .semibold, design: .monospaced))
                            .foregroundColor(VoltedgeTheme.textMuted)
                        Text("User: Girish  •  Pass: Girish7890@A")
                            .font(.system(size: 11, weight: .medium, design: .monospaced))
                            .foregroundColor(VoltedgeTheme.textSecondary)
                    }
                    .padding(.bottom, 24)
                    
                    Spacer()
                }
                .padding(.horizontal, 20)
            }
        }
    }
}
