//
//  PetWindowController.swift
//  DesktopPet
//
//  Created by Montosha on 8/22/25.
//
import SwiftUI
import AppKit


final class PetWindowController: NSObject {
private let window: NSPanel
private let hosting: NSHostingView<PetView>
private let model: PetModel


// Simple random walk motion
private var motionTimer: Timer?
private var dx: CGFloat = 2
private var dy: CGFloat = 2


init(rootModel: PetModel) {
self.model = rootModel


let content = PetView(model: rootModel)
hosting = NSHostingView(rootView: content)


window = NSPanel(
contentRect: NSRect(x: 100, y: 100, width: 160, height: 160),
styleMask: [.nonactivatingPanel, .borderless],
backing: .buffered,
defer: false
)
window.level = .floating
window.hasShadow = true
window.backgroundColor = .clear
window.isOpaque = false
window.hidesOnDeactivate = false
window.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
window.isMovableByWindowBackground = true
window.contentView = hosting
super.init()
startMotion()
}


func show() { window.orderFrontRegardless() }


func togglePause() { model.isPaused.toggle() }


func centerOnCurrentSpace() {
if let screen = NSScreen.main {
let frame = screen.visibleFrame
let newOrigin = CGPoint(x: frame.midX - window.frame.width/2, y: frame.midY - window.frame.height/2)
window.setFrameOrigin(newOrigin)
}
}


private func startMotion() {
motionTimer?.invalidate()
motionTimer = Timer.scheduledTimer(withTimeInterval: 0.02, repeats: true) { [weak self] _ in
guard let self else { return }
guard !self.model.isPaused else { return }
guard let screen = self.window.screen ?? NSScreen.main else { return }
var frame = self.window.frame
frame.origin.x += self.dx
frame.origin.y += self.dy


let bounds = screen.visibleFrame.insetBy(dx: 0, dy: 0)


if frame.minX <= bounds.minX || frame.maxX >= bounds.maxX { self.dx *= -1 }
if frame.minY <= bounds.minY || frame.maxY >= bounds.maxY { self.dy *= -1 }


self.window.setFrame(frame, display: false)
}
}
}
