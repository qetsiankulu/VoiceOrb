//
//  Demo.swift
//  VoiceOrbDemo
//
//  Created by Qetsia Nkulu  on 12/4/25.
//
import SwiftUI

struct VoiceOrbDemo: View {
    @State private var currentState: OrbState = .idle
    
    var body: some View {
        VStack(spacing: 40) {
            Spacer()
            
            // Voice Orb
            VoiceOrb(orbState: currentState)
            
            Spacer()
            
            // Control Buttons
                HStack(spacing: 20) {
                    StateButton(
                        title: "Idle",
                        state: .idle,
                        currentState: currentState,
                        color: .gray,
                        action: { currentState = .idle }
                    )
                    
                    StateButton(
                        title: "Listening",
                        state: .listening,
                        currentState: currentState,
                        color: Color(hex: "#00B8D9"),
                        action: { currentState = .listening }
                    )
                    
                    StateButton(
                        title: "Talking",
                        state: .talking,
                        currentState: currentState,
                        color: Color(hex: "#FF6F61"),
                        action: { currentState = .talking }
                    )
                }
                .padding(.bottom, 50)
            }
        }
    }

    // MARK: - State Button Component
    struct StateButton: View {
        let title: String
        let state: OrbState
        let currentState: OrbState
        let color: Color
        let action: () -> Void
        
        private var isActive: Bool {
            currentState == state
        }
        
        var body: some View {
            Button(action: action) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(width: 100, height: 50)
                    .background(isActive ? color : color.opacity(0.5))
                    .cornerRadius(10)
            }
        }
    }

#Preview {
    VoiceOrbDemo()
}
