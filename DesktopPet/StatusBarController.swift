//
//  StatusBarController.swift
//  DesktopPet
//
//  Created by Montosha on 8/22/25.
//
import AppKit
import SwiftUI


final class StatusBarController {
private var statusItem: NSStatusItem!
private var popover = NSPopover()
private let model: PetModel
private weak var petController: PetWindowController?


init(model: PetModel, petController: PetWindowController) {
self.model = model
self.petController = petController
setupStatusItem()
setupPopover()
}


private func setupStatusItem() {
statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
if let button = statusItem.button {
button.title = "\(model.mood) \(model.name)"
button.action = #selector(togglePopover(_:))
button.target = self
}
// Update the title when mood/name change
NotificationCenter.default.addObserver(forName: .NSManagedObjectContextObjectsDidChange, object: nil, queue: .main) { _ in }
// Simpler: use a periodic timer to update the label
Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
guard let self else { return }
self.statusItem.button?.title = "\(self.model.mood) \(self.model.name)"
}
}


private func setupPopover() {
popover.behavior = .transient
popover.contentSize = NSSize(width: 260, height: 200)
popover.contentViewController = NSHostingController(rootView: StatusContentView(model: model, petController: petController))
}


@objc private func togglePopover(_ sender: AnyObject?) {
if let button = statusItem.button {
if popover.isShown {
popover.performClose(sender)
} else {
popover.show(relativeTo: button.bounds, of: button, preferredEdge: .minY)
}
}
}
}


struct StatusContentView: View {
@ObservedObject var model: PetModel
weak var petController: PetWindowController?


var body: some View {
VStack(alignment: .leading, spacing: 12) {
Text("\(model.mood) Meet \(model.name)")
.font(.headline)
HStack {
Text("Hunger")
ProgressView(value: model.hunger/100)
}
HStack(spacing: 8) {
Button("Feed") { model.feed() }
Button(model.isPaused ? "Resume" : "Pause") { model.isPaused.toggle() }
}
Divider()
HStack(spacing: 8) {
Button("Center Pet") { petController?.centerOnCurrentSpace() }
Button("Reset Stats") { model.reset() }
}
Divider()
TextField("Rename pet", text: $model.name)
.textFieldStyle(.roundedBorder)
Spacer()
HStack { Spacer(); Button("Close") { NSApp.keyWindow?.close() } }
}
.padding(12)
}
}
