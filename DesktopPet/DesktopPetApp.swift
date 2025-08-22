//
//  DesktopPetApp.swift
//  DesktopPet
//
//  Created by Montosha on 8/22/25.
//
import SwiftUI


@main
struct DesktopPetApp: App {
@NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate


var body: some Scene {
// We won't present a default window; the pet uses a custom floating window
Settings {
SettingsView()
}
}
}


final class AppDelegate: NSObject, NSApplicationDelegate {
private var statusBar: StatusBarController?
private var petController: PetWindowController?


func applicationDidFinishLaunching(_ notification: Notification) {
NSApp.setActivationPolicy(.accessory) // menu-bar/app-without-dock icon
let model = PetModel()
petController = PetWindowController(rootModel: model)
statusBar = StatusBarController(model: model, petController: petController!)
petController?.show()
}
}
