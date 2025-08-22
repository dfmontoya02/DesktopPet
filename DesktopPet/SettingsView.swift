//
//  SettingsView.swift
//  DesktopPet
//
//  Created by Montosha on 8/22/25.
//
import SwiftUI


struct SettingsView: View {
@AppStorage("launchAtLogin") private var launchAtLogin: Bool = false // placeholder toggle


var body: some View {
Form {
Toggle("(Optional) Launch at login (placeholder)", isOn: $launchAtLogin)
Text("Tip: Right‑click the pet for quick actions. Drag the pet window to move it.")
}
.padding()
.frame(width: 380, height: 160)
}
}
