//
//  PetView.swift
//  DesktopPet
//
//  Created by Montosha on 8/22/25.
//
import SwiftUI


struct PetView: View {
@ObservedObject var model: PetModel
@State private var isHover = false


var body: some View {
ZStack {
// Click-through padding area; use a capsule background for grab
RoundedRectangle(cornerRadius: 20)
.fill(.ultraThinMaterial)
.opacity(isHover ? 0.85 : 0.55)
.overlay(
VStack(spacing: 6) {
Text(model.mood)
.font(.system(size: 56))
.shadow(radius: 2)
Text(model.name)
.font(.headline)
ProgressView(value: model.hunger/100) {
Text("Hunger")
}
.frame(width: 110)


HStack(spacing: 8) {
Button("Feed 🍎") { model.feed() }
Button("Pet 🤏") { model.pet() }
}
.buttonStyle(.borderedProminent)
.controlSize(.small)
}
.padding(12)
)
.frame(width: 150, height: 150)
.onHover { isHover = $0 }
.contextMenu {
Button(model.isPaused ? "Resume" : "Pause") { model.isPaused.toggle() }
Button("Nap 💤") { model.nap() }
Divider()
Button("Reset Stats") { model.reset() }
}
}
.ignoresSafeArea()
}
}
