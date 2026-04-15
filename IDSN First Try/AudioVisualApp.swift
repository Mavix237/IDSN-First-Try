//
//  AudioVisualApp.swift
//

import SwiftUI

@main
struct AudioVisualApp: App {

    @State private var appModel = AppModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(appModel)
        }
        .windowStyle(.volumetric)
        .defaultSize(width: 0.5, height: 0.4, depth: 0.01, in: .meters)

        // Option 1 — Musical instrument ring
        ImmersiveSpace(id: appModel.instrumentSpaceID) {
            ImmersiveView()
                .environment(appModel)
                .onAppear { appModel.immersiveSpaceState = .open }
                .onDisappear { appModel.immersiveSpaceState = .closed }
        }
        .immersionStyle(selection: .constant(.progressive), in: .progressive)

        // Option 2 — Plain ring of spheres
        ImmersiveSpace(id: appModel.ringSpaceID) {
            RingImmersiveView()
                .environment(appModel)
                .onAppear { appModel.immersiveSpaceState = .open }
                .onDisappear { appModel.immersiveSpaceState = .closed }
        }
        .immersionStyle(selection: .constant(.progressive), in: .progressive)
    }
}
