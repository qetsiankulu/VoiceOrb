//
//  ContentView.swift
//  VoiceOrbDemo
//
//  Created by Qetsia Nkulu  on 11/13/25.
//

import SwiftUI
import Orb

enum OrbState {
    case idle
    case listening
    case talking
}


struct VoiceOrb: View {
    @State private var orbState: OrbState
    @State private var isDarkMode: Bool = false
    
    init(orbState: OrbState = .idle) {
        _orbState = State(initialValue: orbState)
    }
    
    var body: some View {
        OrbView(configuration: configuration(for: orbState))
            .scaleEffect(scale(for: orbState))
            .animation(animation(for: orbState), value: orbState)
            .frame(width: 200, height: 200)
            .padding(.bottom, 100)
        
    }
    
    // MARK: - Configuration
    private func configuration(for state: OrbState) -> OrbConfiguration {
        switch state {
        case .idle:
            return OrbConfiguration(
                backgroundColors: [
                    Color(hex: "#FF6F61").opacity(0.4),  // softer coral
                    Color(hex: "#00B8D9").opacity(0.4)
                ],
                glowColor: Color(hex: "#00B8D9").opacity(0.6),
                coreGlowIntensity: 0.7,
                showBackground: true,
                showWavyBlobs: true,
                showParticles: false,
                showGlowEffects: true,
                showShadow: false,
                speed: 20   // slow, calm
            )
            
        case .listening:
            return OrbConfiguration(
                backgroundColors: [
                    Color(hex: "#00B8D9"),               // cyan-forward
                    Color(hex: "#FF6F61").opacity(0.8)
                ],
                glowColor: Color(hex: "#00B8D9"),
                coreGlowIntensity: 1.2,
                showBackground: true,
                showWavyBlobs: true,
                showParticles: false,
                showGlowEffects: true,
                showShadow: true,
                speed: 50   // medium, responsive
            )
            
            
        case .talking:
            return OrbConfiguration(
                backgroundColors: [
                    Color(hex: "#FF6F61"),               // coral-forward
                    Color(hex: "#00B8D9")
                ],
                glowColor: Color(hex: "#FF6F61"),
                coreGlowIntensity: 1.8,
                showBackground: true,
                showWavyBlobs: true,
                showParticles: true,                     // extra energy
                showGlowEffects: true,
                showShadow: true,
                speed: 90   // fast, energetic
            )
        }
    }
    
    // MARK: - Outer animation
    private func scale(for state: OrbState) -> CGFloat {
        switch state {
        case .idle:      return 0.9
        case .listening: return 1.0
        case .talking:   return 1.1
        }
    }

    private func animation(for state: OrbState) -> Animation {
        switch state {
        case .idle:
            return .easeInOut(duration: 1.2)  // slow breathing
        case .listening:
            return .easeInOut(duration: 0.6)
        case .talking:
            return .spring(response: 0.35, dampingFraction: 0.6)
        }
    }
}

// add an extension to pass Hex codes for oclors
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)

        let r, g, b: UInt64
        switch hex.count {
        case 6: // RGB
            (r, g, b) = ((int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        default:
            (r, g, b) = (1, 1, 1)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: 1
        )
    }
}

#Preview("Idle") {
    VoiceOrb(orbState: .idle)
}

#Preview("Listening") {
    VoiceOrb(orbState: .listening)

}

#Preview("Talking") {
        VoiceOrb(orbState: .talking)
}


