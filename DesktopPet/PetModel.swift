//
//  PetModel.swift
//  DesktopPet
//
//  Created by Montosha on 8/22/25.
//
import Foundation
import Combine
import AppKit


final class PetModel: ObservableObject {
@Published var name: String {
didSet { UserDefaults.standard.set(name, forKey: "pet.name") }
}


@Published var hunger: Double {
didSet { UserDefaults.standard.set(hunger, forKey: "pet.hunger") }
}


@Published var mood: String = "🙂" // quick visual


@Published var isPaused: Bool = false


private var timer: AnyCancellable?


init() {
self.name = UserDefaults.standard.string(forKey: "pet.name") ?? "Bubby"
self.hunger = UserDefaults.standard.double(forKey: "pet.hunger")
if self.hunger == 0 { self.hunger = 50 }
startTimers()
}


func feed() {
hunger = max(0, hunger - 15)
updateMood()
NSSound(named: NSSound.Name("Tink"))?.play()
}


func pet() {
hunger = max(0, hunger - 3)
updateMood()
}


func nap() { // quick reset
hunger = min(100, hunger + 5) // naps make time pass → slightly hungrier
updateMood()
}


func reset() {
hunger = 50
updateMood()
}


private func startTimers() {
timer = Timer.publish(every: 2.0, on: .main, in: .common).autoconnect().sink { [weak self] _ in
guard let self else { return }
guard !isPaused else { return }
self.hunger = min(100, self.hunger + 1.0)
self.updateMood()
}
}


private func updateMood() {
switch hunger {
case 0..<25: mood = "😋" // satisfied
case 25..<60: mood = "🙂"
case 60..<85: mood = "😕"
default: mood = "😭"
}
}
}
